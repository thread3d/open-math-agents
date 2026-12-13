import OMAReductions.R_Erdos572_erdos_572_R1_H3_R1_H2_R1
import Mathlib

open SimpleGraph

namespace OMA.R_Erdos572_erdos_572_R1_H3_R1_H2_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, 6 ≤ k → k = 6 → ∃ C J : ℕ, 1 ≤ C ∧ ∀ j ≥ J, ∃ G : SimpleGraph (Fin (2 ^ j)), ∃ _ : DecidableRel G.Adj, (cycleGraph (2 * k)).Free G ∧ (2 ^ j) ^ (k + 1) ≤ C * G.edgeFinset.card ^ k
def H2 : Prop := ∀ k : ℕ, 6 ≤ k → k ≠ 6 → ∃ C J : ℕ, 1 ≤ C ∧ ∀ j ≥ J, ∃ G : SimpleGraph (Fin (2 ^ j)), ∃ _ : DecidableRel G.Adj, (cycleGraph (2 * k)).Free G ∧ (2 ^ j) ^ (k + 1) ≤ C * G.edgeFinset.card ^ k
theorem main : H1 → H2 → OMA.R_Erdos572_erdos_572_R1_H3_R1_H2_R1.H2 := by
  intro hA hB k hk
  by_cases h : k = 6
  · exact hA k hk h
  · exact hB k hk h
end OMA.R_Erdos572_erdos_572_R1_H3_R1_H2_R1_H2_R1
