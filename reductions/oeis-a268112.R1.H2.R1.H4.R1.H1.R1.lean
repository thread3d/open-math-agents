import OMAReductions.R_oeis_a268112_R1_H2_R1_H4_R1
import Mathlib

open Finset OMA.S_oeis_a268112

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a268112_R1_H2_R1_H4_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 11 ≤ k → (∀ j : ℕ, 1 ≤ j → 1 ≤ k / 11 ^ j → (11:ℤ) ∣ (H (k / 11 ^ j)).num) → k = 11 → ¬ (11:ℤ)^4 ∣ (H k).num
def H2 : Prop := ∀ k : ℕ, 11 ≤ k → (∀ j : ℕ, 1 ≤ j → 1 ≤ k / 11 ^ j → (11:ℤ) ∣ (H (k / 11 ^ j)).num) → k ≠ 11 → ¬ (11:ℤ)^4 ∣ (H k).num
theorem main : H1 → H2 → OMA.R_oeis_a268112_R1_H2_R1_H4_R1.H1 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 11
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_oeis_a268112_R1_H2_R1_H4_R1_H1_R1
