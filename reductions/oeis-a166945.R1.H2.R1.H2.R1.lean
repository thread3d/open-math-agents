import OMAReductions.R_oeis_a166945_R1_H2_R1
import Mathlib

open OMA.S_oeis_a166945

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a166945_R1_H2_R1_H2_R1

def H1 : Prop := ∀ m : ℕ, 197 < m → 6 ∣ m → a m = 2 * m → m = 198 → (m-1).Prime ∧ (m+1).Prime
def H2 : Prop := ∀ m : ℕ, 197 < m → 6 ∣ m → a m = 2 * m → m ≠ 198 → (m-1).Prime ∧ (m+1).Prime
theorem main : H1 → H2 → OMA.R_oeis_a166945_R1_H2_R1.H2 := by
  intro hA hB m
  intro h1
  intro h2
  intro h3
  by_cases h : m = 198
  · exact hA m h1 h2 h3 h
  · exact hB m h1 h2 h3 h
end OMA.R_oeis_a166945_R1_H2_R1_H2_R1
