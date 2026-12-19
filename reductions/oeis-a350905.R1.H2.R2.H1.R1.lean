import OMAReductions.R_oeis_a350905_R1_H2_R2
import Mathlib

open OMA.R_oeis_a350905_R1

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a350905_R1_H2_R2_H1_R1

def H1 : Prop := ∀ j : ℕ, 2 ≤ j → j % 4 = 3 → ¬ 3 ∣ j → j = 7 → ¬ ((3*j).choose 3 ∣ (3^(3*j)-3).choose 2 ∧ (3*j).choose 3 ∣ (3^(3*j)-2).choose 3)
def H2 : Prop := ∀ j : ℕ, 2 ≤ j → j % 4 = 3 → ¬ 3 ∣ j → j ≠ 7 → ¬ ((3*j).choose 3 ∣ (3^(3*j)-3).choose 2 ∧ (3*j).choose 3 ∣ (3^(3*j)-2).choose 3)
theorem main : H1 → H2 → OMA.R_oeis_a350905_R1_H2_R2.H1 := by
  intro hA hB j
  intro h1
  intro h2
  intro h3
  by_cases h : j = 7
  · exact hA j h1 h2 h3 h
  · exact hB j h1 h2 h3 h
end OMA.R_oeis_a350905_R1_H2_R2_H1_R1
