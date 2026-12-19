import OMAReductions.R_oeis_a357506_R1_H1_R1
import Mathlib

open OMA.S_oeis_a357506 Polynomial

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a357506_R1_H1_R1_H2_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 7 ≤ p → p = 7 → (((2 * p).choose p : ℕ) : ZMod (p ^ 5)) = 2 - 2 * (p : ZMod (p ^ 5)) ^ 2 * ∑ k ∈ Finset.Ico 1 p, (((k : ℕ) : ZMod (p ^ 5))⁻¹) ^ 2
def H2 : Prop := ∀ p : ℕ, p.Prime → 7 ≤ p → p ≠ 7 → (((2 * p).choose p : ℕ) : ZMod (p ^ 5)) = 2 - 2 * (p : ZMod (p ^ 5)) ^ 2 * ∑ k ∈ Finset.Ico 1 p, (((k : ℕ) : ZMod (p ^ 5))⁻¹) ^ 2
theorem main : H1 → H2 → OMA.R_oeis_a357506_R1_H1_R1.H2 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 7
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_oeis_a357506_R1_H1_R1_H2_R1
