import OMAReductions.R_OeisA259667_conjecture_2_R1_H2_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA259667_conjecture_2_R1_H2_R2_H1_R1

def H1 : Prop := ∀ j : ℕ, 3 ^ 45 < j → ¬ 3 ∣ j → 2 ∉ Nat.digits 3 (4 ^ (j % 3 ^ 45) % 3 ^ 46) → j = 1 → 2 ∈ Nat.digits 3 (4 ^ j / 3 ^ 46)
def H2 : Prop := ∀ j : ℕ, 3 ^ 45 < j → ¬ 3 ∣ j → 2 ∉ Nat.digits 3 (4 ^ (j % 3 ^ 45) % 3 ^ 46) → j ≠ 1 → 2 ∈ Nat.digits 3 (4 ^ j / 3 ^ 46)
theorem main : H1 → H2 → OMA.R_OeisA259667_conjecture_2_R1_H2_R2.H1 := by
  intro hA hB j
  intro h1
  intro h2
  intro h3
  by_cases h : j = 1
  · exact hA j h1 h2 h3 h
  · exact hB j h1 h2 h3 h
end OMA.R_OeisA259667_conjecture_2_R1_H2_R2_H1_R1
