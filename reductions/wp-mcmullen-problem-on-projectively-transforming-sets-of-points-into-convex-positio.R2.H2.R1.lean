import OMAReductions.R_wp_mcmullen_problem_on_projectively_transforming_sets_of_points_into_convex_positio_R2
import Mathlib

open OMA.S_wp_mcmullen_problem_on_projectively_transforming_sets_of_points_into_convex_positio

/-! Split at the least admissible value. -/

namespace OMA.R_wp_mcmullen_problem_on_projectively_transforming_sets_of_points_into_convex_positio_R2_H2_R1

def H1 : Prop := ∀ d : ℕ, 2 ≤ d → d = 2 → ¬ McMullenProp d (2 * d + 2)
def H2 : Prop := ∀ d : ℕ, 2 ≤ d → d ≠ 2 → ¬ McMullenProp d (2 * d + 2)
theorem main : H1 → H2 → OMA.R_wp_mcmullen_problem_on_projectively_transforming_sets_of_points_into_convex_positio_R2.H2 := by
  intro hA hB d
  intro h1
  by_cases h : d = 2
  · exact hA d h1 h
  · exact hB d h1 h
end OMA.R_wp_mcmullen_problem_on_projectively_transforming_sets_of_points_into_convex_positio_R2_H2_R1
