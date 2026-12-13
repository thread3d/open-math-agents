import OMAReductions.R_oeis_a160218_R1
import Mathlib

open OMA.S_oeis_a160218

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a160218_R1_H4_R1

def H1 : Prop := ∀ i : ℕ, 1 ≤ i → (b i).Prime → i = 1 → b i = mex (i - 1)
def H2 : Prop := ∀ i : ℕ, 1 ≤ i → (b i).Prime → i ≠ 1 → b i = mex (i - 1)
theorem main : H1 → H2 → OMA.R_oeis_a160218_R1.H4 := by
  intro hA hB i
  intro h1
  intro h2
  by_cases h : i = 1
  · exact hA i h1 h2 h
  · exact hB i h1 h2 h
end OMA.R_oeis_a160218_R1_H4_R1
