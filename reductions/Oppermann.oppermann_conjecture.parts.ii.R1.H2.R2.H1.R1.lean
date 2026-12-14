import OMAReductions.R_Oppermann_oppermann_conjecture_parts_ii_R1_H2_R2
import Mathlib

open Finset ArithmeticFunction

/-! Split at the least admissible value. -/

namespace OMA.R_Oppermann_oppermann_conjecture_parts_ii_R1_H2_R2_H1_R1

def H1 : Prop := ∀ x : ℕ, 1000 < x → x = 1001 → ∃ n ∈ Ioo (x ^ 2) (x * (x + 1)), IsPrimePow n
def H2 : Prop := ∀ x : ℕ, 1000 < x → x ≠ 1001 → ∃ n ∈ Ioo (x ^ 2) (x * (x + 1)), IsPrimePow n
theorem main : H1 → H2 → OMA.R_Oppermann_oppermann_conjecture_parts_ii_R1_H2_R2.H1 := by
  intro hA hB x
  intro h1
  by_cases h : x = 1001
  · exact hA x h1 h
  · exact hB x h1 h
end OMA.R_Oppermann_oppermann_conjecture_parts_ii_R1_H2_R2_H1_R1
