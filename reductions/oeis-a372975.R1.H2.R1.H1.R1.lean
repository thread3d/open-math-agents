import OMAReductions.R_oeis_a372975_R1_H2_R1
import Mathlib

open OMA.S_oeis_a372975

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a372975_R1_H2_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 3000 < k+4 → ((terms k).headD 0).primeFactors.card ≠ 1 → (next (terms (k+1))).Prime → k = 1 → next (terms k) < 2*(k+4)
def H2 : Prop := ∀ k : ℕ, 3000 < k+4 → ((terms k).headD 0).primeFactors.card ≠ 1 → (next (terms (k+1))).Prime → k ≠ 1 → next (terms k) < 2*(k+4)
theorem main : H1 → H2 → OMA.R_oeis_a372975_R1_H2_R1.H1 := by
  intro hA hB k
  intro h1
  intro h2
  intro h3
  by_cases h : k = 1
  · exact hA k h1 h2 h3 h
  · exact hB k h1 h2 h3 h
end OMA.R_oeis_a372975_R1_H2_R1_H1_R1
