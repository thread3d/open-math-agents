import OMAReductions.R_Erdos142_erdos_142_variants_lower_R20
import Mathlib

open Asymptotics Erdos142 Filter
open scoped Topology

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos142_erdos_142_variants_lower_R20_H2_R1

def H1 : Prop := ∀ k : ℕ, 4 ≤ k → k = 4 → ∀ N : ℕ, r k N ≤ r 3 N
def H2 : Prop := ∀ k : ℕ, 4 ≤ k → k ≠ 4 → ∀ N : ℕ, r k N ≤ r 3 N
theorem main : H1 → H2 → OMA.R_Erdos142_erdos_142_variants_lower_R20.H2 := by
  intro hA hB k
  intro h1
  by_cases h : k = 4
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_Erdos142_erdos_142_variants_lower_R20_H2_R1
