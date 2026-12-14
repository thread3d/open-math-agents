import OMAReductions.R_oeis_a014197_R1_H1_R3
import Mathlib

open OMA.R_oeis_a014197_R1

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a014197_R1_H1_R3_H1_R1

def H1 : Prop := ∀ x : ℕ, 0 < x → 1806 ^ 2 ∣ x → 8 ∣ x → ¬ 25 ∣ x → x = 1 → ∃ y : ℕ, 0 < y ∧ y ≠ x ∧ y.totient = x.totient
def H2 : Prop := ∀ x : ℕ, 0 < x → 1806 ^ 2 ∣ x → 8 ∣ x → ¬ 25 ∣ x → x ≠ 1 → ∃ y : ℕ, 0 < y ∧ y ≠ x ∧ y.totient = x.totient
theorem main : H1 → H2 → OMA.R_oeis_a014197_R1_H1_R3.H1 := by
  intro hA hB x
  intro h1
  intro h2
  intro h3
  intro h4
  by_cases h : x = 1
  · exact hA x h1 h2 h3 h4 h
  · exact hB x h1 h2 h3 h4 h
end OMA.R_oeis_a014197_R1_H1_R3_H1_R1
