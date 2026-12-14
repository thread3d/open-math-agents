import OMAReductions.R_oeis_a348429_R1
import Mathlib

open OMA.S_oeis_a348429

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a348429_R1_H1_R1

def H1 : Prop := ∀ N : ℕ, 0 < N → 10 ∣ N → N = 10 → ¬ IsPalindrome N
def H2 : Prop := ∀ N : ℕ, 0 < N → 10 ∣ N → N ≠ 10 → ¬ IsPalindrome N
theorem main : H1 → H2 → OMA.R_oeis_a348429_R1.H1 := by
  intro hA hB N
  intro h1
  intro h2
  by_cases h : N = 10
  · exact hA N h1 h2 h
  · exact hB N h1 h2 h
end OMA.R_oeis_a348429_R1_H1_R1
