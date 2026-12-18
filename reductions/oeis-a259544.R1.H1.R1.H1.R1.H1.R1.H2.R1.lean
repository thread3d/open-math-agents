import OMAReductions.R_oeis_a259544_R1_H1_R1_H1_R1_H1_R1
import Mathlib

open scoped BigOperators
open OMA.S_oeis_a259544
open SixGapCertificate OMA.S_oeis_a259544

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a259544_R1_H1_R1_H1_R1_H1_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 9 ≤ n → n ≤ 10 → n = 9 → 2 ^ (n - 1) ≤ a n
def H2 : Prop := ∀ n : ℕ, 9 ≤ n → n ≤ 10 → n ≠ 9 → 2 ^ (n - 1) ≤ a n
theorem main : H1 → H2 → OMA.R_oeis_a259544_R1_H1_R1_H1_R1_H1_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 9
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a259544_R1_H1_R1_H1_R1_H1_R1_H2_R1
