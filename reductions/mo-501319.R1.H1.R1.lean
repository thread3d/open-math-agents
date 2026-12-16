import OMAReductions.R_mo_501319_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_mo_501319_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 0 < n → n = 1 → (OMA.S_mo_501319.oddColumnSum n = 0 ↔ n % 4 = 2 ∧ ¬ OMA.S_mo_501319.represented n)
def H2 : Prop := ∀ n : ℕ, 0 < n → n ≠ 1 → (OMA.S_mo_501319.oddColumnSum n = 0 ↔ n % 4 = 2 ∧ ¬ OMA.S_mo_501319.represented n)
theorem main : H1 → H2 → OMA.R_mo_501319_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_mo_501319_R1_H1_R1
