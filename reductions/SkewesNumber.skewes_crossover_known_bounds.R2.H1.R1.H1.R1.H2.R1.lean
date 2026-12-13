import OMAReductions.R_SkewesNumber_skewes_crossover_known_bounds_R2_H1_R1_H1_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_SkewesNumber_skewes_crossover_known_bounds_R2_H1_R1_H1_R1_H2_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 10 ^ 7 < p → p ≤ 10 ^ 10 → p = 10000019 → Chebyshev.theta p ≤ p
def H2 : Prop := ∀ p : ℕ, p.Prime → 10 ^ 7 < p → p ≤ 10 ^ 10 → p ≠ 10000019 → Chebyshev.theta p ≤ p
theorem main : H1 → H2 → OMA.R_SkewesNumber_skewes_crossover_known_bounds_R2_H1_R1_H1_R1.H2 := by
  intro hA hB p
  intro h1
  intro h2
  intro h3
  by_cases h : p = 10000019
  · exact hA p h1 h2 h3 h
  · exact hB p h1 h2 h3 h
end OMA.R_SkewesNumber_skewes_crossover_known_bounds_R2_H1_R1_H1_R1_H2_R1
