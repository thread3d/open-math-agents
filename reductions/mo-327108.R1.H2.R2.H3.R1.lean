import OMAReductions.R_mo_327108_R1_H2_R2
import Mathlib

open PowerSeries
open scoped PowerSeries.WithPiTopology

/-! Split at the least admissible value. -/

namespace OMA.R_mo_327108_R1_H2_R2_H3_R1

def H1 : Prop := ∀ M : ℕ, 109 < M → ¬ IsPrimePow M → M = 110 → ∀ i j : ℕ, ∃ k : ℕ, (Fintype.card (Nat.Partition k) : ZMod M) = (Fintype.card (Nat.Partition i) : ZMod M) * (Fintype.card (Nat.Partition j) : ZMod M)
def H2 : Prop := ∀ M : ℕ, 109 < M → ¬ IsPrimePow M → M ≠ 110 → ∀ i j : ℕ, ∃ k : ℕ, (Fintype.card (Nat.Partition k) : ZMod M) = (Fintype.card (Nat.Partition i) : ZMod M) * (Fintype.card (Nat.Partition j) : ZMod M)
theorem main : H1 → H2 → OMA.R_mo_327108_R1_H2_R2.H3 := by
  intro hA hB M
  intro h1
  intro h2
  by_cases h : M = 110
  · exact hA M h1 h2 h
  · exact hB M h1 h2 h
end OMA.R_mo_327108_R1_H2_R2_H3_R1
