import OMAReductions.R_Erdos368_erdos_368_upper_bound_R2
import Mathlib

open Filter

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos368_erdos_368_upper_bound_R2_H2_R1

def H1 : Prop := ∀ j : ℕ, 1 ≤ j → j = 1 → ∀ N : ℕ, ∃ n ≥ N, Erdos368.F n ^ j < (Nat.log 3 n) ^ (2 * j + 1)
def H2 : Prop := ∀ j : ℕ, 1 ≤ j → j ≠ 1 → ∀ N : ℕ, ∃ n ≥ N, Erdos368.F n ^ j < (Nat.log 3 n) ^ (2 * j + 1)
theorem main : H1 → H2 → OMA.R_Erdos368_erdos_368_upper_bound_R2.H2 := by
  intro hA hB j
  intro h1
  by_cases h : j = 1
  · exact hA j h1 h
  · exact hB j h1 h
end OMA.R_Erdos368_erdos_368_upper_bound_R2_H2_R1
