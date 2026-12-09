import MyLaw.Kernel.Basic

namespace MyLaw

def idBytes (id : String) : List UInt8 := id.toByteArray.data.toList

def edgeOrdered (xs ys : List String) : Bool :=
  match xs.getLast?, ys.head? with
  | some a, some b => decide (idBytes a < idBytes b)
  | _, _ => true

def increasingFrom : List String → String → Bool
  | [], _ => true
  | next :: rest, prev => decide (idBytes prev < idBytes next) && increasingFrom rest next

def increasingIds : List String → Bool
  | [] => true
  | a :: rest => increasingFrom rest a

private theorem pairwiseOfIncreasing : ∀ (ids : List String), increasingIds ids = true → ids.Pairwise (fun a b => idBytes a < idBytes b)
  | [], _ => .nil
  | [_], _ => by simp
  | a :: b :: rest, h => by
    simp only [increasingIds, increasingFrom, Bool.and_eq_true, decide_eq_true_eq] at h
    have tail := pairwiseOfIncreasing (b :: rest) h.2
    apply List.Pairwise.cons _ tail
    intro c hc
    rcases List.mem_cons.mp hc with (rfl | hc)
    · exact h.1
    · exact List.lt_trans h.1 (List.rel_of_pairwise_cons tail hc)

private theorem increasingFromAppend (a : String) (xs ys : List String)
    (h : increasingFrom xs a = true)
    (k : increasingFrom ys (xs.getLastD a) = true) :
    increasingFrom (xs ++ ys) a = true := by
  induction xs generalizing a with
  | nil => simpa using k
  | cons x xs ih =>
    simp only [increasingFrom, Bool.and_eq_true, List.cons_append] at h ⊢
    refine ⟨h.1, ih x h.2 ?_⟩
    cases xs <;> exact k

theorem increasingAppend (xs ys : List String)
    (h : increasingIds xs = true)
    (k : increasingIds ys = true)
    (edge : edgeOrdered xs ys = true) :
    increasingIds (xs ++ ys) = true := by
  cases xs with
  | nil => exact k
  | cons a xs =>
    apply increasingFromAppend a xs ys h
    cases ys with
    | nil => rfl
    | cons b ys =>
      change (decide (idBytes (xs.getLastD a) < idBytes b) && increasingFrom ys b) = true
      have last : (a :: xs).getLast? = some (xs.getLastD a) := by cases xs <;> rfl
      rw [edgeOrdered, last] at edge
      simp only [Bool.and_eq_true]
      exact ⟨edge, k⟩

theorem nodupOfIncreasing (ids : List String) (h : increasingIds ids = true) : ids.Nodup := by
  have unequal : ∀ {a b : String}, idBytes a < idBytes b → a ≠ b := by
    intro a b lt eq
    subst b
    exact List.lt_irrefl (idBytes a) lt
  exact (pairwiseOfIncreasing _ h).imp unequal

end MyLaw
