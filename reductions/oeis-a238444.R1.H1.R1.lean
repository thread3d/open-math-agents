import OMAReductions.R_oeis_a238444_R1
import Mathlib

open OMA.S_oeis_a238444

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a238444_R1_H1_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 5 ≤ p → p = 5 → count p = 2 + ((Finset.Icc 2 (p - 3)).filter (fun i => (i.factorial : ZMod p) = 1 ∨ (i.factorial : ZMod p) = -1)).card
def H2 : Prop := ∀ p : ℕ, p.Prime → 5 ≤ p → p ≠ 5 → count p = 2 + ((Finset.Icc 2 (p - 3)).filter (fun i => (i.factorial : ZMod p) = 1 ∨ (i.factorial : ZMod p) = -1)).card
theorem main : H1 → H2 → OMA.R_oeis_a238444_R1.H1 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 5
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_oeis_a238444_R1_H1_R1
