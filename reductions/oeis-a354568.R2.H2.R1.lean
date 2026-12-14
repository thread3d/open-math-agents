import OMAReductions.R_oeis_a354568_R2
import Mathlib

open OMA.S_oeis_a354568 SimpleGraph
open Equiv

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a354568_R2_H2_R1

def H1 : Prop := ∀ k : ℕ, 3 ≤ k → k = 3 → (kneser (2 * k + 1) k).IsHamiltonian
def H2 : Prop := ∀ k : ℕ, 3 ≤ k → k ≠ 3 → (kneser (2 * k + 1) k).IsHamiltonian
theorem main : H1 → H2 → OMA.R_oeis_a354568_R2.H2 := by
  intro hA hB k
  intro h1
  by_cases h : k = 3
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_oeis_a354568_R2_H2_R1
