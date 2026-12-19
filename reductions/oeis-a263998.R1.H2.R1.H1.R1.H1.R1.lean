import OMAReductions.R_oeis_a263998_R1_H2_R1_H1_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a263998_R1_H2_R1_H1_R1_H1_R1

def H1 : Prop := ∀ r : ℕ, 0 < r → r = 1 → (((Finset.Icc (-(r : ℤ)) (r : ℤ) ×ˢ Finset.Icc (-(r : ℤ)) (r : ℤ)).filter (fun xy ↦ xy.1 ^ 2 + 2 * xy.2 ^ 2 = (r : ℤ))).card : ℤ) = 2 * ∑ d ∈ r.divisors, ZMod.χ₈' d
def H2 : Prop := ∀ r : ℕ, 0 < r → r ≠ 1 → (((Finset.Icc (-(r : ℤ)) (r : ℤ) ×ˢ Finset.Icc (-(r : ℤ)) (r : ℤ)).filter (fun xy ↦ xy.1 ^ 2 + 2 * xy.2 ^ 2 = (r : ℤ))).card : ℤ) = 2 * ∑ d ∈ r.divisors, ZMod.χ₈' d
theorem main : H1 → H2 → OMA.R_oeis_a263998_R1_H2_R1_H1_R1.H1 := by
  intro hA hB r
  intro h1
  by_cases h : r = 1
  · exact hA r h1 h
  · exact hB r h1 h
end OMA.R_oeis_a263998_R1_H2_R1_H1_R1_H1_R1
