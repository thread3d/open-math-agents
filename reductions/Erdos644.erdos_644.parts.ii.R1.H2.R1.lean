import OMAReductions.R_Erdos644_erdos_644_parts_ii_R1
import Mathlib

open Filter Asymptotics Erdos644

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos644_erdos_644_parts_ii_R1_H2_R1

def H1 : Prop := ∀ r : ℕ, 3 ≤ r → r = 3 → ∃ c : ℝ, 0 < c ∧ ∀ᶠ k : ℕ in atTop, c ≤ ((Hypergraph.subfamilyTransversalBound k r 2).toNat : ℝ) / (k : ℝ)
def H2 : Prop := ∀ r : ℕ, 3 ≤ r → r ≠ 3 → ∃ c : ℝ, 0 < c ∧ ∀ᶠ k : ℕ in atTop, c ≤ ((Hypergraph.subfamilyTransversalBound k r 2).toNat : ℝ) / (k : ℝ)
theorem main : H1 → H2 → OMA.R_Erdos644_erdos_644_parts_ii_R1.H2 := by
  intro hA hB r
  intro h1
  by_cases h : r = 3
  · exact hA r h1 h
  · exact hB r h1 h
end OMA.R_Erdos644_erdos_644_parts_ii_R1_H2_R1
