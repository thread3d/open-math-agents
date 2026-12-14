import OMAReductions.R_oeis_a059998_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a059998_R2_H1_R1

def H1 : Prop := ∀ n : ℕ, 5 < n → n ≤ 18005 → n = 6 → ∃ p q r : ℕ, Nat.Prime p ∧ Nat.Prime q ∧ Nat.Prime r ∧ p + q + r = n
def H2 : Prop := ∀ n : ℕ, 5 < n → n ≤ 18005 → n ≠ 6 → ∃ p q r : ℕ, Nat.Prime p ∧ Nat.Prime q ∧ Nat.Prime r ∧ p + q + r = n
theorem main : H1 → H2 → OMA.R_oeis_a059998_R2.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 6
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a059998_R2_H1_R1
