namespace MyLaw

inductive Status where
  | inForce | deleted | repealed | omitted
  deriving DecidableEq, BEq, Repr

structure Provision where
  id : String
  page : Nat
  printedStatus : Status
  status : Status
  bodySha256 : String
  deriving Repr

structure Ref where
  id : String
  source : String
  quoteSha256 : String
  page : Nat
  target : Option String
  targetRoot : Option String
  deriving Repr

structure RootGroup where
  name : String
  provisions : List Provision

def named (provision : Provision) (id : String) : Bool :=
  provision.id == id

def present (table : RootGroup) (id : String) : Bool :=
  table.provisions.any (fun provision => named provision id)

def live (table : RootGroup) (ref : Ref) : Bool :=
  match ref.target with
  | none => false
  | some id =>
    table.provisions.any (fun root => named root table.name && root.status == .inForce) &&
    table.provisions.any (fun provision => named provision id && decide (provision.status = .inForce))

def allLive (table : RootGroup) (refs : List Ref) : Bool :=
  refs.all (live table)

theorem liveWitness {table : RootGroup} {ref : Ref} (proof : live table ref = true) :
    ∃ provision ∈ table.provisions, ref.target = some provision.id ∧ provision.status = .inForce := by
  cases target : ref.target with
  | none => simp [live, target] at proof
  | some id =>
    simp only [live, target, Bool.and_eq_true] at proof
    have memberProof := proof.2
    simp only [List.any_eq_true, Bool.and_eq_true, named, beq_iff_eq, decide_eq_true_eq] at memberProof
    obtain ⟨provision, member, label, status⟩ := memberProof
    exact ⟨provision, member, congrArg some label.symm, status⟩

theorem allLiveWitness {table : RootGroup} {refs : List Ref} (proof : allLive table refs = true)
    {ref : Ref} (member : ref ∈ refs) :
    ∃ provision ∈ table.provisions, ref.target = some provision.id ∧ provision.status = .inForce := by
  exact liveWitness ((List.all_eq_true.mp proof) ref member)

def missing (table : RootGroup) (ref : Ref) : Bool :=
  match ref.target with
  | none => false
  | some id => !present table id

def missingRoot (roots : List String) (root : String) : Bool :=
  !roots.any (· == root)

def inactive (table : RootGroup) (ref : Ref) (status : Status) : Bool :=
  status != .inForce && match ref.target with
  | none => false
  | some id => table.provisions.any (fun provision =>
      provision.status == status &&
        (named provision id || (provision.id.toByteArray.data.toList ++ [47]).isPrefixOf id.toByteArray.data.toList))

end MyLaw
