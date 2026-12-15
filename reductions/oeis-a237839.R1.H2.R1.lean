import OMAReductions.R_oeis_a237839_R1
import Mathlib

open OMA.S_oeis_a237839

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a237839_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 104 < n → n = 105 → 4 * n < ((Finset.Icc n (n ^ 2)).filter (fun x => (T x).Prime ∧ (T x + 2).Prime)).card
def H2 : Prop := ∀ n : ℕ, 104 < n → n ≠ 105 → 4 * n < ((Finset.Icc n (n ^ 2)).filter (fun x => (T x).Prime ∧ (T x + 2).Prime)).card
theorem main : H1 → H2 → OMA.R_oeis_a237839_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 105
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a237839_R1_H2_R1
