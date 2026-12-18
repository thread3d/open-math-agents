import OMAReductions.R_oeis_a203533_R1
import Mathlib

open Finset
open OMA.S_oeis_a203533

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a203533_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 1 ≤ n → n = 1 → (sf (n - 1)).factorization 2 ≤ (v n).factorization 2
def H2 : Prop := ∀ n : ℕ, 1 ≤ n → n ≠ 1 → (sf (n - 1)).factorization 2 ≤ (v n).factorization 2
theorem main : H1 → H2 → OMA.R_oeis_a203533_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a203533_R1_H1_R1
