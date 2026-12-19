import OMAReductions.R_oeis_a363162_R1
import Mathlib

open OMA.S_oeis_a363162

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a363162_R1_H2_R1

def H1 : Prop := ∀ c : ℕ, 2 ≤ c → c = 2 → ∀ N : ℕ, ∃ k, N ≤ k ∧ ((terms k).getD 0 0 + (terms k).getD 1 0).primeFactors.card = c
def H2 : Prop := ∀ c : ℕ, 2 ≤ c → c ≠ 2 → ∀ N : ℕ, ∃ k, N ≤ k ∧ ((terms k).getD 0 0 + (terms k).getD 1 0).primeFactors.card = c
theorem main : H1 → H2 → OMA.R_oeis_a363162_R1.H2 := by
  intro hA hB c
  intro h1
  by_cases h : c = 2
  · exact hA c h1 h
  · exact hB c h1 h
end OMA.R_oeis_a363162_R1_H2_R1
