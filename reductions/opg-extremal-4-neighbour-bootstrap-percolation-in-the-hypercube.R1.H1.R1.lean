import OMAReductions.R_opg_extremal_4_neighbour_bootstrap_percolation_in_the_hypercube_R1
import Mathlib

open OMA.S_opg_extremal_4_neighbour_bootstrap_percolation_in_the_hypercube

/-! Split at the least admissible value. -/

namespace OMA.R_opg_extremal_4_neighbour_bootstrap_percolation_in_the_hypercube_R1_H1_R1

def H1 : Prop := ∀ d : ℕ, 4 ≤ d → d = 4 → (d * (d ^ 2 + 3 * d + 14) + 23) / 24 + 1 ≤ m (hypercube d) 4
def H2 : Prop := ∀ d : ℕ, 4 ≤ d → d ≠ 4 → (d * (d ^ 2 + 3 * d + 14) + 23) / 24 + 1 ≤ m (hypercube d) 4
theorem main : H1 → H2 → OMA.R_opg_extremal_4_neighbour_bootstrap_percolation_in_the_hypercube_R1.H1 := by
  intro hA hB d
  intro h1
  by_cases h : d = 4
  · exact hA d h1 h
  · exact hB d h1 h
end OMA.R_opg_extremal_4_neighbour_bootstrap_percolation_in_the_hypercube_R1_H1_R1
