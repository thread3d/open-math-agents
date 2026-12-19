import OMAReductions.R_oeis_a374575_R1
import Mathlib

open OMA.S_oeis_a374575 (a next rad terms)

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a374575_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 2 ≤ k → k = 2 → ∀ bound : ℕ, ∃ i : ℕ, bound ≤ i ∧ Nat.Coprime ((terms i).getD ((terms i).length - 1) 0) k ∧ ∃ m, rad ((terms i).getD ((terms i).length - 2) 0 * (terms i).getD ((terms i).length - 1) 0 * k) = primorial m
def H2 : Prop := ∀ k : ℕ, 2 ≤ k → k ≠ 2 → ∀ bound : ℕ, ∃ i : ℕ, bound ≤ i ∧ Nat.Coprime ((terms i).getD ((terms i).length - 1) 0) k ∧ ∃ m, rad ((terms i).getD ((terms i).length - 2) 0 * (terms i).getD ((terms i).length - 1) 0 * k) = primorial m
theorem main : H1 → H2 → OMA.R_oeis_a374575_R1.H1 := by
  intro hA hB k
  intro h1
  by_cases h : k = 2
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_oeis_a374575_R1_H1_R1
