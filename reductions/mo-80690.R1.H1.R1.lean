import OMAReductions.R_mo_80690_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_mo_80690_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 1 < n → n ≤ 10000 → n = 2 → ∃ x y z : ℕ, 0 < x ∧ 0 < y ∧ 0 < z ∧ (4 : ℚ) / n = 1 / x + 1 / y + 1 / z
def H2 : Prop := ∀ n : ℕ, 1 < n → n ≤ 10000 → n ≠ 2 → ∃ x y z : ℕ, 0 < x ∧ 0 < y ∧ 0 < z ∧ (4 : ℚ) / n = 1 / x + 1 / y + 1 / z
theorem main : H1 → H2 → OMA.R_mo_80690_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 2
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_mo_80690_R1_H1_R1
