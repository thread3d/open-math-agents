import OMAReductions.R_Brocard_brocard_conjecture_R1_H2_R1
import Mathlib

open Finset ArithmeticFunction

/-! Split at the least admissible value. -/

namespace OMA.R_Brocard_brocard_conjecture_R1_H2_R1_H1_R1

def H1 : Prop := ∀ x : ℕ, 2 ≤ x → x < 256 → x = 2 → ∃ p : ℕ, p.Prime ∧ x * (x + 1) < p ∧ p < (x + 1) ^ 2
def H2 : Prop := ∀ x : ℕ, 2 ≤ x → x < 256 → x ≠ 2 → ∃ p : ℕ, p.Prime ∧ x * (x + 1) < p ∧ p < (x + 1) ^ 2
theorem main : H1 → H2 → OMA.R_Brocard_brocard_conjecture_R1_H2_R1.H1 := by
  intro hA hB x
  intro h1
  intro h2
  by_cases h : x = 2
  · exact hA x h1 h2 h
  · exact hB x h1 h2 h
end OMA.R_Brocard_brocard_conjecture_R1_H2_R1_H1_R1
