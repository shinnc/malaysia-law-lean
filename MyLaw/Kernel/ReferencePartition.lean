import MyLaw.Kernel.Unique

namespace MyLaw

def checkedIds (table : RootGroup) (refs : List Ref) (_ : allLive table refs = true) : List String :=
  refs.map Ref.id

def missingId (table : RootGroup) (ref : Ref) (_ : missing table ref = true) : String :=
  ref.id

def inactiveId (table : RootGroup) (ref : Ref) (status : Status)
    (_ : inactive table ref status = true) : String :=
  ref.id

def missingRootId (roots : List String) (ref : Ref)
    (_ : (ref.targetRoot.map (missingRoot roots)) = some true) : String :=
  ref.id

-- IDs end in sixteen hexadecimal digits. Keep the full ID for the equality check.
private def referenceKey (id : String) : Nat :=
  let bytes := idBytes id
  (bytes.drop (bytes.length - 16)).foldl (fun key byte =>
    let n := byte.toNat
    key * 16 + (if n < 97 then n - 48 else n - 87)) 0

private def clearBit (bit : Nat) (entry : Nat × String) : Bool :=
  !entry.1.testBit bit

private def radixIds : Nat → List (Nat × String) → List (Nat × String)
  | 0, ids => ids
  | bit + 1, a :: b :: rest =>
    let ids := a :: b :: rest
    radixIds bit (ids.filter (clearBit bit)) ++ radixIds bit (ids.filter fun entry => !clearBit bit entry)
  | _ + 1, ids => ids

private theorem radixIdsPerm (bits : Nat) (ids : List (Nat × String)) : (radixIds bits ids).Perm ids := by
  induction bits generalizing ids with
  | zero => exact List.Perm.refl ids
  | succ bit ih =>
    cases ids with
    | nil => exact List.Perm.nil
    | cons a tail =>
      cases tail with
      | nil => exact List.Perm.refl [a]
      | cons b rest =>
        simp only [radixIds]
        exact ((ih _).append (ih _)).trans (List.filter_append_perm (clearBit bit) _)

def sortReferenceIds (ids : List String) : List String :=
  (radixIds 64 (ids.map fun id => (referenceKey id, id))).map Prod.snd

theorem referencePartition {all outcomes : List String}
    (same : all = sortReferenceIds outcomes) : all.Perm outcomes := by
  rw [same]
  simpa [sortReferenceIds, List.map_map, Function.comp_def] using
    (radixIdsPerm 64 (outcomes.map fun id => (referenceKey id, id))).map Prod.snd

end MyLaw
