import OMAReductions.R_oeis_a054979_R1_H2_R2
import Mathlib

open Finset OMA.S_oeis_a054979

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a054979_R1_H2_R2_H2_R1

def H1 : Prop := ∀ k : ℕ, IsEPerfect k → 203 ≤ k.factorization 2 → k = 203 → 3 ∣ k
def H2 : Prop := ∀ k : ℕ, IsEPerfect k → 203 ≤ k.factorization 2 → k ≠ 203 → 3 ∣ k
theorem main : H1 → H2 → OMA.R_oeis_a054979_R1_H2_R2.H2 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 203
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_oeis_a054979_R1_H2_R2_H2_R1
