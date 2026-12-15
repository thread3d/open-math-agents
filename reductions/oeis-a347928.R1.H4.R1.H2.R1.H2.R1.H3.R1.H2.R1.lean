import OMAReductions.R_oeis_a347928_R1_H4_R1_H2_R1_H2_R1_H3_R1
import Mathlib

open Polynomial OMA.S_oeis_a347928 OMA.R_oeis_a347928_R1

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a347928_R1_H4_R1_H2_R1_H2_R1_H3_R1_H2_R1

def H1 : Prop := ∀ m : ℕ, 1 ≤ m → 3 ∣ padicValNat 2 m + 1 → ¬ 18 ∣ padicValNat 2 m + 1 → (2 * m + 1) % 3 = 2 → m = 1 → ¬ (3 : ℤ) ∣ (P (2 * m + 1)).content
def H2 : Prop := ∀ m : ℕ, 1 ≤ m → 3 ∣ padicValNat 2 m + 1 → ¬ 18 ∣ padicValNat 2 m + 1 → (2 * m + 1) % 3 = 2 → m ≠ 1 → ¬ (3 : ℤ) ∣ (P (2 * m + 1)).content
theorem main : H1 → H2 → OMA.R_oeis_a347928_R1_H4_R1_H2_R1_H2_R1_H3_R1.H2 := by
  intro hA hB m
  intro h1
  intro h2
  intro h3
  intro h4
  by_cases h : m = 1
  · exact hA m h1 h2 h3 h4 h
  · exact hB m h1 h2 h3 h4 h
end OMA.R_oeis_a347928_R1_H4_R1_H2_R1_H2_R1_H3_R1_H2_R1
