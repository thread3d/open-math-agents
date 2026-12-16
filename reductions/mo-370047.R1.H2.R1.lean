import OMAReductions.R_mo_370047_R1
import Mathlib

open ArithmeticFunction Finset

/-! Split at the least admissible value. -/

namespace OMA.R_mo_370047_R1_H2_R1

def H1 : Prop := ∀ x : ℕ, Odd x → 1 < x → ¬ IsSquare x → ¬ IsSquare (sigma 1 (x ^ 2)) → sigma 1 (sigma 1 (x ^ 2)) < 2 * sigma 1 (x ^ 2) → x = 2 → sigma 1 (sigma 1 (x ^ 2)) ≠ 2 * x * sigma 1 x
def H2 : Prop := ∀ x : ℕ, Odd x → 1 < x → ¬ IsSquare x → ¬ IsSquare (sigma 1 (x ^ 2)) → sigma 1 (sigma 1 (x ^ 2)) < 2 * sigma 1 (x ^ 2) → x ≠ 2 → sigma 1 (sigma 1 (x ^ 2)) ≠ 2 * x * sigma 1 x
theorem main : H1 → H2 → OMA.R_mo_370047_R1.H2 := by
  intro hA hB x
  intro h1
  intro h2
  intro h3
  intro h4
  intro h5
  by_cases h : x = 2
  · exact hA x h1 h2 h3 h4 h5 h
  · exact hB x h1 h2 h3 h4 h5 h
end OMA.R_mo_370047_R1_H2_R1
