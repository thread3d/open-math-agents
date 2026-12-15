import OMAReductions.R_Erdos885_erdos_885_R1
import Mathlib

open Erdos885 Nat Set Finset

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos885_erdos_885_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 5 ≤ k → k = 5 → ∃ Ns : Finset ℕ, (∀ n ∈ Ns, 1 ≤ n) ∧ Ns.card = k ∧ (⋂ n ∈ Ns, factorDifferenceSet n).ncard ≥ k
def H2 : Prop := ∀ k : ℕ, 5 ≤ k → k ≠ 5 → ∃ Ns : Finset ℕ, (∀ n ∈ Ns, 1 ≤ n) ∧ Ns.card = k ∧ (⋂ n ∈ Ns, factorDifferenceSet n).ncard ≥ k
theorem main : H1 → H2 → OMA.R_Erdos885_erdos_885_R1.H1 := by
  intro hA hB k
  intro h1
  by_cases h : k = 5
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_Erdos885_erdos_885_R1_H1_R1
