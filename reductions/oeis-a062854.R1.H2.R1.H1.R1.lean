import OMAReductions.R_oeis_a062854_R1_H2_R1
import Mathlib

open OMA.S_oeis_a062854 Finset Real
open OMA.R_oeis_a062854_R1

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a062854_R1_H2_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, n ≤ 100000 → 5393 ≤ n → n = 5393 → (n:ℝ)/(log (n:ℝ)-1) ≤ n.primeCounting
def H2 : Prop := ∀ n : ℕ, n ≤ 100000 → 5393 ≤ n → n ≠ 5393 → (n:ℝ)/(log (n:ℝ)-1) ≤ n.primeCounting
theorem main : H1 → H2 → OMA.R_oeis_a062854_R1_H2_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 5393
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a062854_R1_H2_R1_H1_R1
