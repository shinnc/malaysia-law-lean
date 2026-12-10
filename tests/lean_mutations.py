"""Check that six invalid proofs and an axiom-dependent proof are rejected."""
import re
import subprocess
from contextlib import contextmanager
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def generated_file(directory, pattern):
    matches = [p for p in (ROOT / "MyLaw" / directory).glob("*.lean")
               if re.search(pattern, p.read_text(), re.M)]
    assert len(matches) == 1, matches
    return matches[0]


@contextmanager
def replaced(path, old, new):
    original = path.read_text()
    assert original.count(old) == 1, (path, old)
    path.write_text(original.replace(old, new))
    try:
        yield
    finally:
        path.write_text(original)


def rejected(label, module, expected):
    run = subprocess.run(["lake", "build", module], cwd=ROOT, text=True,
                         stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    assert run.returncode and expected in run.stdout and "proved that the proposition" in run.stdout, run.stdout
    print(f"{label}: {next(line for line in run.stdout.splitlines() if line.startswith('error:') and expected in line)}")


def singleton(path, name=r"refs_\w+"):
    return re.search(rf'^def ({name}) : List Ref := \[\n(  ⟨[^\n]+⟩)\n\]\ntheorem [^\n]+\n',
                     path.read_text(), re.M)


def outcome_entry(path, group):
    return re.search(rf'^  checkedIds \w+ {group} {group}_checked,\n', path.read_text(), re.M)[0]


def rejects_native_axiom():
    path = ROOT / "MyLaw/Refs/Act265Faults_0.lean"
    certificate = re.search(
        r"^theorem act265_rbe6d9b7790a2851b_absent .* := by decide$", path.read_text(), re.M
    )[0]
    with replaced(path, certificate, certificate + " +native"):
        subprocess.run(["lake", "build", "MyLaw"], cwd=ROOT, check=True)
        run = subprocess.run(["bash", "tools/audit.sh"], cwd=ROOT, text=True,
                             stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
        assert run.returncode != 0, run.stdout
        diagnostic = next((line for line in run.stdout.splitlines()
                           if "unexpected axioms" in line and "_native.decide" in line), None)
        assert diagnostic, run.stdout
        print(f"Native proof rejected (exit {run.returncode}): {diagnostic}", flush=True)


def main():
    article = r'^  ⟨"const/art4", \d+, \.inForce, \.inForce, "[0-9a-f]{64}"⟩,?$'
    path = generated_file("Data", article)
    old = re.search(article, path.read_text(), re.M)[0]
    with replaced(path, old, old.replace(".inForce", ".repealed")):
        rejected("L1", "MyLaw.Refs.Const", "MyLaw/Refs/Const_0.lean")

    section = r'^  ⟨"act136/s10", \d+, \.inForce, \.inForce, "[0-9a-f]{64}"⟩,?$'
    path = generated_file("Data", section)
    old = re.search(section, path.read_text(), re.M)[0]
    with replaced(path, old, old.rstrip(",") + ",\n" + old):
        rejected("L2", "MyLaw.Data.Act136", "MyLaw/Data/Act136.lean")

    path = ROOT / "MyLaw/Refs/Act574Unresolved.lean"
    first = re.search(r'^  ⟨.*,$\n', path.read_text(), re.M)[0]
    with replaced(path, first, ""):
        rejected("L3", "MyLaw.Refs.Act574", "MyLaw/Refs/Act574.lean")

    live = ROOT / "MyLaw/Refs/Act136_0.lean"
    block = singleton(live, "refs_Act136_s15_0")
    index = ROOT / "MyLaw/Refs/Act136.lean"
    with replaced(live, block[0], ""), replaced(index, outcome_entry(index, block[1]), ""):
        with replaced(index, "def Act136_unchecked : List Ref := [].flatten",
                      f"def Act136_unchecked : List Ref := [[{block[2].strip()}]].flatten"):
            rejected("L4", "MyLaw.Refs.Act136", "MyLaw/Refs/Act136.lean")
        rejected("L4b", "MyLaw.Refs.Act136", "MyLaw/Refs/Act136.lean")

    penal_live = ROOT / "MyLaw/Refs/Act574_0.lean"
    block = singleton(penal_live)
    penal_index = ROOT / "MyLaw/Refs/Act574.lean"
    with (replaced(penal_live, block[0], ""), replaced(penal_index, outcome_entry(penal_index, block[1]), ""),
          replaced(path, first, block[2] + ",\n")):
        rejected("L4c", "MyLaw.Refs.Act574", "MyLaw/Refs/Act574.lean")

    rejects_native_axiom()


if __name__ == "__main__":
    try:
        main()
    finally:
        # Lake can remove an object file when a mutation fails to build.
        subprocess.run(["lake", "build"], cwd=ROOT, check=True)
