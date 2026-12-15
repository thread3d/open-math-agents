import OMAReductions.R_Green68_green_68_variants_f_four_polynomial_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_Green68_green_68_variants_f_four_polynomial_R1_H2_R1

def H1 : Prop := ∀ j : ℕ, 0 < j → j = 1 → ∃ C : ℕ, ∀ (p : ℕ) [Fact p.Prime], Green68.maxNoThreeCollinear 4 p ^ j ≤ C ^ j * p ^ (2 * j + 1)
def H2 : Prop := ∀ j : ℕ, 0 < j → j ≠ 1 → ∃ C : ℕ, ∀ (p : ℕ) [Fact p.Prime], Green68.maxNoThreeCollinear 4 p ^ j ≤ C ^ j * p ^ (2 * j + 1)
theorem main : H1 → H2 → OMA.R_Green68_green_68_variants_f_four_polynomial_R1.H2 := by
  intro hA hB j
  intro h1
  by_cases h : j = 1
  · exact hA j h1 h
  · exact hB j h1 h
end OMA.R_Green68_green_68_variants_f_four_polynomial_R1_H2_R1
