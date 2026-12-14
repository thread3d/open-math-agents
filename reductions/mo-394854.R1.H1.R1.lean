import OMAReductions.R_mo_394854_R1
import Mathlib

open OMA.S_mo_394854 OMA.S_mo_394854.CharacterCode Set Filter
open scoped Topology

/-! Split at the least admissible value. -/

namespace OMA.R_mo_394854_R1_H1_R1

def H1 : Prop := ∀ v : ℕ, 0 < v → v = 1 → ∀ d : ℕ, Nonempty (↥(simplexLayer d v) ≃ CodeClass v (d+1))
def H2 : Prop := ∀ v : ℕ, 0 < v → v ≠ 1 → ∀ d : ℕ, Nonempty (↥(simplexLayer d v) ≃ CodeClass v (d+1))
theorem main : H1 → H2 → OMA.R_mo_394854_R1.H1 := by
  intro hA hB v
  intro h1
  by_cases h : v = 1
  · exact hA v h1 h
  · exact hB v h1 h
end OMA.R_mo_394854_R1_H1_R1
