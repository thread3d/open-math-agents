import OMAReductions.R_CramerConjecture_cramer_conjecture_variants_strict_bound_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_CramerConjecture_cramer_conjecture_variants_strict_bound_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 4 ≤ n → n < 50 → n = 4 → CramerConjecture.cramerRatio n < 1
def H2 : Prop := ∀ n : ℕ, 4 ≤ n → n < 50 → n ≠ 4 → CramerConjecture.cramerRatio n < 1
theorem main : H1 → H2 → OMA.R_CramerConjecture_cramer_conjecture_variants_strict_bound_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 4
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_CramerConjecture_cramer_conjecture_variants_strict_bound_R1_H1_R1
