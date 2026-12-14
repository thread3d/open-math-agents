import OMAReductions.R_Erdos368_erdos_368_lower_bound_R1
import Mathlib

open Filter Erdos368

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos368_erdos_368_lower_bound_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 1 ≤ n → n = 1 → 0 < (F n : ℝ)
def H2 : Prop := ∀ n : ℕ, 1 ≤ n → n ≠ 1 → 0 < (F n : ℝ)
theorem main : H1 → H2 → OMA.R_Erdos368_erdos_368_lower_bound_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_Erdos368_erdos_368_lower_bound_R1_H2_R1
