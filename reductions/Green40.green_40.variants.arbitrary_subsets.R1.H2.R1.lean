import OMAReductions.R_Green40_green_40_variants_arbitrary_subsets_R1
import Mathlib

open Filter Topology
open scoped ENNReal

/-! Split at the least admissible value. -/

namespace OMA.R_Green40_green_40_variants_arbitrary_subsets_R1_H2_R1

def H1 : Prop := ∀ r : ℕ, 0 < r → r = 1 → Green40.f_tilde (r + 1) ≤ 6 * Green40.f_tilde r
def H2 : Prop := ∀ r : ℕ, 0 < r → r ≠ 1 → Green40.f_tilde (r + 1) ≤ 6 * Green40.f_tilde r
theorem main : H1 → H2 → OMA.R_Green40_green_40_variants_arbitrary_subsets_R1.H2 := by
  intro hA hB r
  intro h1
  by_cases h : r = 1
  · exact hA r h1 h
  · exact hB r h1 h
end OMA.R_Green40_green_40_variants_arbitrary_subsets_R1_H2_R1
