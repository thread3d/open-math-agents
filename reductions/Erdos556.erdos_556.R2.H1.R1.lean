import OMAReductions.R_Erdos556_erdos_556_R2
import Mathlib

open SimpleGraph
open scoped SimpleGraph

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos556_erdos_556_R2_H1_R1

def H1 : Prop := ∀ n : ℕ, 4 ≤ n → n = 4 → ∀ G : SimpleGraph (Fin (2 * n - 1)), cycleGraph n ⊑ G ∨ cycleGraph n ⊑ Gᶜ
def H2 : Prop := ∀ n : ℕ, 4 ≤ n → n ≠ 4 → ∀ G : SimpleGraph (Fin (2 * n - 1)), cycleGraph n ⊑ G ∨ cycleGraph n ⊑ Gᶜ
theorem main : H1 → H2 → OMA.R_Erdos556_erdos_556_R2.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 4
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_Erdos556_erdos_556_R2_H1_R1
