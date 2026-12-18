import OMAReductions.R_OeisA7918_conjecture2_R2_H2_R1_H2_R1
import Mathlib

open Real Nat

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA7918_conjecture2_R2_H2_R1_H2_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, Odd n → 17 ≤ n → n < 90000000 → n = 17 → (n : ℝ) / Real.log n ≤ (Nat.primeCounting n : ℝ)
def H2 : Prop := ∀ n : ℕ, Odd n → 17 ≤ n → n < 90000000 → n ≠ 17 → (n : ℝ) / Real.log n ≤ (Nat.primeCounting n : ℝ)
theorem main : H1 → H2 → OMA.R_OeisA7918_conjecture2_R2_H2_R1_H2_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  by_cases h : n = 17
  · exact hA n h1 h2 h3 h
  · exact hB n h1 h2 h3 h
end OMA.R_OeisA7918_conjecture2_R2_H2_R1_H2_R1_H2_R1
