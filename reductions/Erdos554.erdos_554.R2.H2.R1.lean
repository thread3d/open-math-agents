import OMAReductions.R_Erdos554_erdos_554_R2
import Mathlib

open Filter SimpleGraph
open scoped Topology

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos554_erdos_554_R2_H2_R1

def H1 : Prop := ∀ n : ℕ, 2 ≤ n → n = 2 → ∀ M : ℕ, ∃ K : ℕ, ∀ k ≥ K, 0 < SimpleGraph.multicolourGraphRamsey k (completeGraph (Fin 3)) ∧ M * SimpleGraph.multicolourGraphRamsey k (cycleGraph (2 * n + 1)) ≤ SimpleGraph.multicolourGraphRamsey k (completeGraph (Fin 3))
def H2 : Prop := ∀ n : ℕ, 2 ≤ n → n ≠ 2 → ∀ M : ℕ, ∃ K : ℕ, ∀ k ≥ K, 0 < SimpleGraph.multicolourGraphRamsey k (completeGraph (Fin 3)) ∧ M * SimpleGraph.multicolourGraphRamsey k (cycleGraph (2 * n + 1)) ≤ SimpleGraph.multicolourGraphRamsey k (completeGraph (Fin 3))
theorem main : H1 → H2 → OMA.R_Erdos554_erdos_554_R2.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 2
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_Erdos554_erdos_554_R2_H2_R1
