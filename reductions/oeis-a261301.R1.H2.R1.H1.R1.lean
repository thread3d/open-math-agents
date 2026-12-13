import OMAReductions.R_oeis_a261301_R1_H2_R1
import Mathlib

open OMA.S_oeis_a261301

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a261301_R1_H2_R1_H1_R1

def H1 : Prop := ∀ i : ℕ, 3000 < i+1 → 1 < a i → a i ∣ i → i = 3001 → (i+1).Prime
def H2 : Prop := ∀ i : ℕ, 3000 < i+1 → 1 < a i → a i ∣ i → i ≠ 3001 → (i+1).Prime
theorem main : H1 → H2 → OMA.R_oeis_a261301_R1_H2_R1.H1 := by
  intro hA hB i
  intro h1
  intro h2
  intro h3
  by_cases h : i = 3001
  · exact hA i h1 h2 h3 h
  · exact hB i h1 h2 h3 h
end OMA.R_oeis_a261301_R1_H2_R1_H1_R1
