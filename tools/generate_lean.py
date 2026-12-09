"""Generate Lean data, reference certificates and audit input."""

import json
import re
from collections import defaultdict
from hashlib import sha256

from common import PARSED, ROOT, dump, load
from references import Catalog

LEAN = ROOT / "MyLaw"
STATUSES = {"in_force": ".inForce", "deleted": ".deleted", "repealed": ".repealed", "omitted": ".omitted"}
CHUNK_SIZE = 50


def literal(text):
    assert not any(ord(char) < 32 and char not in "\n\t\r" for char in text)
    return json.dumps(text, ensure_ascii=False)


def text_digest(text):
    return literal(sha256(text.encode("utf-8")).hexdigest())


def some(target):
    return f"some {literal(target)}" if target is not None else "none"


def ref_literal(ref):
    target = ref["target"]
    root = root_group(target) if target else None
    return (f"⟨{literal(ref['id'])}, {literal(ref['location_id'])}, {text_digest(ref['quote'])},"
            f" {ref['page']}, {some(target)}, {some(root)}⟩")


def ref_name(ref):
    return ref["id"].replace("-", "_")


def namespace(doc):
    return "Const" if doc == "const" else doc.title()


def root_group(label):
    return "/".join(label.split("/")[:2])


def lean_name(key):
    leaf = key.split("/")[-1]
    return namespace(key.split("/")[0]) + "_" + re.sub("[^A-Za-z0-9_]", "_", leaf)


def module_file(module, lines):
    path = ROOT.joinpath(*module.split(".")).with_suffix(".lean")
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text("\n".join(lines) + "\n", encoding="utf-8")


def effective_status(catalog, unit):
    for parent in catalog.ancestry(unit):
        if parent["status"] != "in_force":
            return STATUSES[parent["status"]]
    return ".inForce"


def structure(catalog):
    table_modules = {}
    root_modules = {}
    for doc, document in catalog.docs.items():
        tables = defaultdict(list)
        for unit in document["units"]:
            tables[root_group(unit["id"])].append(unit)
        keys = sorted(tables)
        blocks = []
        for index in range(0, len(keys), CHUNK_SIZE):
            module = f"MyLaw.Data.{namespace(doc)}_{index // CHUNK_SIZE}"
            blocks.append(module)
            lines = ["import MyLaw.Kernel.Basic", "", "namespace MyLaw.Data", ""]
            for key in keys[index:index + CHUNK_SIZE]:
                table_modules[key] = module
                name = lean_name(key)
                lines += [f"def {name} : RootGroup := ⟨{literal(key)}, ["]
                rows = []
                for unit in sorted(tables[key], key=lambda row: row["id"]):
                    body = "\n".join(line["text"] for line in unit["lines"])
                    rows.append(f"  ⟨{literal(unit['id'])}, {unit['page']}, {STATUSES[unit['status']]}, "
                                f"{effective_status(catalog, unit)}, {text_digest(body)}⟩")
                lines += [",\n".join(rows), "]⟩", ""]
            module_file(module, lines + ["end MyLaw.Data"])
        root_module = f"MyLaw.Data.{namespace(doc)}"
        root_modules[doc] = root_module
        name = namespace(doc)
        lines = ["import MyLaw.Kernel.Unique", *(f"import {module}" for module in blocks),
                 "", "namespace MyLaw.Data", "set_option maxRecDepth 8192", "set_option maxHeartbeats 12000000", "",
                 f"def {name}_tables : List RootGroup := ["]
        lines += [",\n".join(f"  {lean_name(key)}" for key in keys), "]", "",
                  f"def {name}_roots : List String := {name}_tables.map RootGroup.name", "",
                  f"def {name}_ids := {name}_tables.flatMap (fun table => table.provisions.map Provision.id)", ""]
        groups = []
        for offset in range(0, len(keys), 12):
            group = f"idBlock_{offset // 12}"
            groups.append(group)
            source = ", ".join(lean_name(key) for key in keys[offset:offset + 12])
            lines += [f"private def {group} : List String := [{source}].flatMap"
                      " (fun table => table.provisions.map Provision.id)",
                      f"private theorem {group}_ordered : increasingIds {group} = true := by decide"]
        proof = groups[-1] + "_ordered"
        for group in reversed(groups[:-1]):
            proof = f"increasingAppend {group} _ {group}_ordered ({proof}) (by decide)"
        lines += ["", f"theorem {name}_nodup : {name}_ids.Nodup :=", "  nodupOfIncreasing _ (" + proof + ")",
                  "", "end MyLaw.Data"]
        module_file(root_module, lines)
    return table_modules, root_modules


def references(refs, modules, roots):
    groups = defaultdict(list)
    outcomes = defaultdict(list)
    for ref in refs:
        groups[ref["document"]].append(ref)
        if ref["resolution"] in {"inactive", "absent"}:
            outcomes[ref["document"]].append(ref)
    all_modules = []
    certificate_names = {}
    lists = 0
    sample = []
    for doc, rows in groups.items():
        refs_by_table = defaultdict(list)
        for row in rows:
            if row["resolution"] == "resolved":
                refs_by_table[root_group(row["target"])].append(row)
        unchecked = [row for row in rows if row["resolution"] not in {"resolved", "inactive", "absent"}]
        keys = list(refs_by_table)
        site_namespace = f"MyLaw.Refs.{namespace(doc)}"
        doc_modules = []
        unchecked_groups = []
        checked_groups = []
        failure_ids = []
        for index in range(0, len(keys), CHUNK_SIZE):
            selected = keys[index:index + CHUNK_SIZE]
            module = f"{site_namespace}_{index // CHUNK_SIZE}"
            all_modules.append(module)
            doc_modules.append(module)
            lines = [*(f"import {dependency}" for dependency in sorted({modules[key] for key in selected})),
                     "", f"namespace {site_namespace}", "open MyLaw.Data", "set_option maxHeartbeats 4000000", "set_option maxRecDepth 4096", ""]
            for key in selected:
                name = lean_name(key)
                records = refs_by_table[key]
                for start in range(0, len(records), 20):
                    lists += 1
                    group_name = f"refs_{name}_{start // 20}"
                    lines += [f"def {group_name} : List Ref := [",
                              ",\n".join("  " + ref_literal(ref) for ref in records[start:start + 20]), "]",
                              f"theorem {group_name}_checked : allLive {name} {group_name} = true := by decide", ""]
                    checked_groups.append(f"checkedIds {name} {group_name} {group_name}_checked")
                    if not sample:
                        sample.append(f"{site_namespace}.{group_name}_checked")
            module_file(module, lines + [f"end {site_namespace}"])
        for index in range(0, len(outcomes[doc]), CHUNK_SIZE):
            selected = outcomes[doc][index:index + CHUNK_SIZE]
            dependencies = set()
            for ref in selected:
                key = root_group(ref["target"])
                dependencies.add(modules.get(key) or roots[key.split("/")[0]])
            module = f"{site_namespace}Faults_{index // CHUNK_SIZE}"
            all_modules.append(module)
            doc_modules.append(module)
            lines = [*(f"import {dependency}" for dependency in sorted(dependencies)),
                     "", f"namespace {site_namespace}", "open MyLaw.Data", "set_option maxHeartbeats 4000000", "set_option maxRecDepth 4096", ""]
            for ref in selected:
                name = ref_name(ref)
                theorem = f"{name}_{ref['resolution']}"
                key = root_group(ref["target"])
                table = lean_name(key)
                lines.append(f"def {name} : Ref := {ref_literal(ref)}")
                if ref["resolution"] == "inactive":
                    status = STATUSES[ref["target_status"]]
                    statement = f"inactive {table} {name} {status} = true"
                    failure_ids.append(f"inactiveId {table} {name} {status} {theorem}")
                elif key in modules:
                    statement = f"missing {table} {name} = true"
                    failure_ids.append(f"missingId {table} {name} {theorem}")
                else:
                    root_index = namespace(key.split("/")[0]) + "_roots"
                    statement = f"missingRoot {root_index} {literal(key)} = true"
                    failure_ids.append(f"missingRootId {root_index} {name} (congrArg some {theorem})")
                lines += [f"theorem {theorem} : {statement} := by decide", ""]
                certificate_names[ref["id"]] = f"{site_namespace}.{theorem}"
                if ref["resolution"] == "inactive" and len(sample) == 1:
                    sample.append(certificate_names[ref["id"]])
            module_file(module, lines + [f"end {site_namespace}"])
        if unchecked:
            module = f"{site_namespace}Unresolved"
            all_modules.append(module)
            doc_modules.append(module)
            lines = ["import MyLaw.Kernel.Basic", "", f"namespace {site_namespace}", ""]
            for offset in range(0, len(unchecked), 50):
                group = f"unresolved_{offset // 50}"
                unchecked_groups.append(group)
                lines += [f"def {group} : List Ref := [",
                          ",\n".join("  " + ref_literal(ref) for ref in unchecked[offset:offset + 50]), "]", ""]
            module_file(module, lines + [f"end {site_namespace}"])
        all_modules.append(site_namespace)
        name = namespace(doc)
        lines = ["import MyLaw.Kernel.ReferencePartition", *(f"import {dependency}" for dependency in doc_modules),
                 "", f"namespace {site_namespace}", "open MyLaw.Data",
                 "set_option maxRecDepth 8192", "set_option maxHeartbeats 12000000", "",
                 f"def {name}_unchecked : List Ref := [{', '.join(unchecked_groups)}].flatten",
                 f"def {name}_allRefs : List Ref := [",
                 ",\n".join("  " + ref_literal(row) for row in sorted(rows, key=lambda row: row["id"])), "]",
                 f"theorem {name}_uncheckedCount : {name}_unchecked.length = {len(unchecked)} := by decide",
                 f"theorem {name}_referenceCount : {name}_allRefs.length = {len(rows)} := by decide",
                 "", f"def {name}_outcomeIds : List String := [",
                 ",\n".join(f"  {group}" for group in checked_groups), "].flatten ++ [",
                 ",\n".join(f"  {identifier}" for identifier in failure_ids), f"] ++ {name}_unchecked.map Ref.id",
                 "", f"theorem {name}_referencePartition : ({name}_allRefs.map Ref.id).Perm {name}_outcomeIds :=",
                 "  referencePartition (by decide)",
                 "", f"theorem {name}_referenceIdsNodup : ({name}_allRefs.map Ref.id).Nodup :=",
                 "  nodupOfIncreasing _ (by decide)",
                 "", f"end {site_namespace}"]
        module_file(site_namespace, lines)
    missing = next((name for name in certificate_names.values() if name.endswith("_absent")), None)
    if missing:
        sample.append(missing)
    return all_modules, certificate_names, lists, sample


def main():
    catalog = Catalog([load(PARSED / "structure" / f"{row['id']}.json")
                       for row in load(PARSED / "extraction.json")])
    for directory in (LEAN / "Data", LEAN / "Refs"):
        if directory.exists():
            for file in directory.glob("*.lean"):
                file.unlink()
    modules, roots = structure(catalog)
    refs = load(PARSED / "references.json")
    ref_modules, certs, lists, sample = references(refs, modules, roots)
    module_file("MyLaw", [*(f"import {module}" for module in sorted([*roots.values(), *ref_modules]))])
    dump(PARSED / "certificates.json", certs)
    (LEAN / "Audit.lean").write_text("import MyLaw\n\n" + "".join(f"#print axioms {name}\n" for name in
                                       ["MyLaw.allLiveWitness", "MyLaw.Data.Const_nodup", "MyLaw.Refs.Const.Const_referenceCount",
                                        "MyLaw.Refs.Const.Const_referencePartition", "MyLaw.Refs.Const.Const_referenceIdsNodup", *sample]), encoding="utf-8")
    provisions = sum(len(doc["units"]) for doc in catalog.docs.values())
    print(f"Stage 5: {provisions} provisions, {len(modules)} root groups, {len(refs)} reference rows,"
          f" {lists} live-reference theorems, {len(certs)} failure theorems")


if __name__ == "__main__":
    main()
