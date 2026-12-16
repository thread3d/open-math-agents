import OMAReductions.R_wp_turan_s_brick_factory_problem_R1
import Mathlib

open OMA.S_wp_turan_s_brick_factory_problem Set

/-! Split at the least admissible value. -/

namespace OMA.R_wp_turan_s_brick_factory_problem_R1_H3_R1

def H1 : Prop := ∀ n : ℕ, Odd n → 5 ≤ n → n = 5 → 4 * (n / 2) * ((n - 1) / 2) ≤ cr (completeBipartiteGraph (Fin 5) (Fin n))
def H2 : Prop := ∀ n : ℕ, Odd n → 5 ≤ n → n ≠ 5 → 4 * (n / 2) * ((n - 1) / 2) ≤ cr (completeBipartiteGraph (Fin 5) (Fin n))
theorem main : H1 → H2 → OMA.R_wp_turan_s_brick_factory_problem_R1.H3 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 5
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_wp_turan_s_brick_factory_problem_R1_H3_R1
