import OMAReductions.R_oeis_a133802_R1
import Mathlib

open OMA.S_oeis_a133802

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a133802_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, n ≤ 10000 → n = 0 → ((0 < n ∧ Even n ∧ ¬ ∃ p q : ℕ, IsCousinPrime p ∧ IsCousinPrime q ∧ n = p + q) ↔ n ∈ ({2, 4, 8, 12, 68, 72, 76, 278, 282, 286, 638, 642, 644, 648, 652, 908, 912, 916, 1058, 1062, 1066, 1328, 1332, 1336, 1418, 1422, 2114, 2118, 2122, 2294, 2298, 2302, 2528, 2532, 2536, 2948, 2952} : Set ℕ))
def H2 : Prop := ∀ n : ℕ, n ≤ 10000 → n ≠ 0 → ((0 < n ∧ Even n ∧ ¬ ∃ p q : ℕ, IsCousinPrime p ∧ IsCousinPrime q ∧ n = p + q) ↔ n ∈ ({2, 4, 8, 12, 68, 72, 76, 278, 282, 286, 638, 642, 644, 648, 652, 908, 912, 916, 1058, 1062, 1066, 1328, 1332, 1336, 1418, 1422, 2114, 2118, 2122, 2294, 2298, 2302, 2528, 2532, 2536, 2948, 2952} : Set ℕ))
theorem main : H1 → H2 → OMA.R_oeis_a133802_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 0
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a133802_R1_H1_R1
