import OMAReductions.R_Erdos242_erdos_242_variants_schinzel_generalization_R3
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_Erdos242_erdos_242_variants_schinzel_generalization_R3_H3_R1

def H1 : Prop := ∀ a : ℕ, 5 ≤ a → a = 5 → ∀ᶠ (n : ℕ) in Filter.atTop, ∃ x y z : ℕ, 1 ≤ x ∧ x < y ∧ y < z ∧ (a / n : ℚ) = 1 / x + 1 / y + 1 / z
def H2 : Prop := ∀ a : ℕ, 5 ≤ a → a ≠ 5 → ∀ᶠ (n : ℕ) in Filter.atTop, ∃ x y z : ℕ, 1 ≤ x ∧ x < y ∧ y < z ∧ (a / n : ℚ) = 1 / x + 1 / y + 1 / z
theorem main : H1 → H2 → OMA.R_Erdos242_erdos_242_variants_schinzel_generalization_R3.H3 := by
  intro hA hB a
  intro h1
  by_cases h : a = 5
  · exact hA a h1 h
  · exact hB a h1 h
end OMA.R_Erdos242_erdos_242_variants_schinzel_generalization_R3_H3_R1
