import OMAReductions.R_OeisA215926_conjecture_1_R1_H1_R3
import Mathlib

open ArithmeticFunction Finset

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA215926_conjecture_1_R1_H1_R3_H3_R1

def H1 : Prop := ∀ n : ℕ, Odd n → ¬ 3 ∣ n → ¬ 5 ∣ n → 7 ∣ n → 15 ≤ n.primeFactors.card → n = 2 → 1 + sigma 1 n ≠ 2 * n
def H2 : Prop := ∀ n : ℕ, Odd n → ¬ 3 ∣ n → ¬ 5 ∣ n → 7 ∣ n → 15 ≤ n.primeFactors.card → n ≠ 2 → 1 + sigma 1 n ≠ 2 * n
theorem main : H1 → H2 → OMA.R_OeisA215926_conjecture_1_R1_H1_R3.H3 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  intro h4
  intro h5
  by_cases h : n = 2
  · exact hA n h1 h2 h3 h4 h5 h
  · exact hB n h1 h2 h3 h4 h5 h
end OMA.R_OeisA215926_conjecture_1_R1_H1_R3_H3_R1
