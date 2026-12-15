import OMAReductions.R_Erdos1178_erdos_1178_R1
import Mathlib

open Filter Asymptotics

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1178_erdos_1178_R1_H2_R1

def H1 : Prop := ∀ r : ℕ, 3 ≤ r → r = 3 → (fun n ↦ (Hypergraph.configurationExtremalNumber n r ((r - 2) * 3 + 3) 3 : ℝ)) =o[atTop] (fun n ↦ (n : ℝ) ^ 2)
def H2 : Prop := ∀ r : ℕ, 3 ≤ r → r ≠ 3 → (fun n ↦ (Hypergraph.configurationExtremalNumber n r ((r - 2) * 3 + 3) 3 : ℝ)) =o[atTop] (fun n ↦ (n : ℝ) ^ 2)
theorem main : H1 → H2 → OMA.R_Erdos1178_erdos_1178_R1.H2 := by
  intro hA hB r
  intro h1
  by_cases h : r = 3
  · exact hA r h1 h
  · exact hB r h1 h
end OMA.R_Erdos1178_erdos_1178_R1_H2_R1
