import OMAReductions.R_oeis_a102084_R1_H2_R1
import Mathlib

open Finset Real
open ArithmeticFunction hiding log
open scoped ArithmeticFunction

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a102084_R1_H2_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 1001 < n → n ≤ 8388608 → n = 1002 → ((range (n+1)).filter fun p => p.Prime ∧ (2*n-p).Prime).Nonempty
def H2 : Prop := ∀ n : ℕ, 1001 < n → n ≤ 8388608 → n ≠ 1002 → ((range (n+1)).filter fun p => p.Prime ∧ (2*n-p).Prime).Nonempty
theorem main : H1 → H2 → OMA.R_oeis_a102084_R1_H2_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1002
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a102084_R1_H2_R1_H1_R1
