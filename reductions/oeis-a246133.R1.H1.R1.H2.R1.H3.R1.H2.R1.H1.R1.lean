import OMAReductions.R_oeis_a246133_R1_H1_R1_H2_R1_H3_R1_H2_R1
import Mathlib

open Finset OMA.R_oeis_a246133_R1_H1_R1_H2_R1 OMA.R_oeis_a246133_R1_H1_R1_H2_R1_H3_R1

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a246133_R1_H1_R1_H2_R1_H3_R1_H2_R1_H1_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 7 ≤ p → p < 2457600 → p ≠ 16843 → p ≠ 2124679 → p = 7 → (∑ k ∈ Finset.Ico 1 (p / 6 + 1), ((k : ZMod p))⁻¹ ^ 3) ≠ 0
def H2 : Prop := ∀ p : ℕ, p.Prime → 7 ≤ p → p < 2457600 → p ≠ 16843 → p ≠ 2124679 → p ≠ 7 → (∑ k ∈ Finset.Ico 1 (p / 6 + 1), ((k : ZMod p))⁻¹ ^ 3) ≠ 0
theorem main : H1 → H2 → OMA.R_oeis_a246133_R1_H1_R1_H2_R1_H3_R1_H2_R1.H1 := by
  intro hA hB p
  intro h1
  intro h2
  intro h3
  intro h4
  intro h5
  by_cases h : p = 7
  · exact hA p h1 h2 h3 h4 h5 h
  · exact hB p h1 h2 h3 h4 h5 h
end OMA.R_oeis_a246133_R1_H1_R1_H2_R1_H3_R1_H2_R1_H1_R1
