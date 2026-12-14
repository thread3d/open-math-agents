import OMAReductions.R_Brocard_brocard_conjecture_R2_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_Brocard_brocard_conjecture_R2_H2_R1_H2_R1

def H1 : Prop := ∀ m : ℕ, 40 ≤ m → m = 40 → ∃ r : ℕ, r.Prime ∧ m ^ 2 < r ∧ r < (m + 1) ^ 2
def H2 : Prop := ∀ m : ℕ, 40 ≤ m → m ≠ 40 → ∃ r : ℕ, r.Prime ∧ m ^ 2 < r ∧ r < (m + 1) ^ 2
theorem main : H1 → H2 → OMA.R_Brocard_brocard_conjecture_R2_H2_R1.H2 := by
  intro hA hB m
  intro h1
  by_cases h : m = 40
  · exact hA m h1 h
  · exact hB m h1 h
end OMA.R_Brocard_brocard_conjecture_R2_H2_R1_H2_R1
