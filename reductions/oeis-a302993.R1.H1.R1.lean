import OMAReductions.R_oeis_a302993_R1
import Mathlib

open Finset
open OMA.S_oeis_a302993 Filter Topology

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a302993_R1_H1_R1

def H1 : Prop := ∀ m : ℕ, 0 < m → m = 1 → (usigma m : ℝ) / m = ∏ p ∈ m.primeFactors, (1 + 1 / (Nat.cast p : ℝ) ^ m.factorization p)
def H2 : Prop := ∀ m : ℕ, 0 < m → m ≠ 1 → (usigma m : ℝ) / m = ∏ p ∈ m.primeFactors, (1 + 1 / (Nat.cast p : ℝ) ^ m.factorization p)
theorem main : H1 → H2 → OMA.R_oeis_a302993_R1.H1 := by
  intro hA hB m
  intro h1
  by_cases h : m = 1
  · exact hA m h1 h
  · exact hB m h1 h
end OMA.R_oeis_a302993_R1_H1_R1
