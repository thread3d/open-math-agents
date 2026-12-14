import OMAReductions.R_oeis_a047160_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a047160_R2_H2_R1

def H1 : Prop := ∀ n : ℕ, 2 ≤ n → 10001 < n → n = 10002 → ∃ m : ℕ, m ≤ n ∧ (n - m).Prime ∧ (n + m).Prime
def H2 : Prop := ∀ n : ℕ, 2 ≤ n → 10001 < n → n ≠ 10002 → ∃ m : ℕ, m ≤ n ∧ (n - m).Prime ∧ (n + m).Prime
theorem main : H1 → H2 → OMA.R_oeis_a047160_R2.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 10002
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a047160_R2_H2_R1
