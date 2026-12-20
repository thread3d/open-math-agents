import OMAReductions.R_oeis_a067843_R1_H2_R1_H3_R1_H1_R1
import Mathlib

open Finset
open scoped BigOperators

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a067843_R1_H2_R1_H3_R1_H1_R1_H1_R1

def H1 : Prop := ∀ x : ℕ, 2 ≤ x → ¬ 3 ∣ x → (2*x^2-3).primeFactors.card ≤ 67 → x = 2 → 2*x^2-3 < 2 * Nat.totient (2*x^2-3)
def H2 : Prop := ∀ x : ℕ, 2 ≤ x → ¬ 3 ∣ x → (2*x^2-3).primeFactors.card ≤ 67 → x ≠ 2 → 2*x^2-3 < 2 * Nat.totient (2*x^2-3)
theorem main : H1 → H2 → OMA.R_oeis_a067843_R1_H2_R1_H3_R1_H1_R1.H1 := by
  intro hA hB x
  intro h1
  intro h2
  intro h3
  by_cases h : x = 2
  · exact hA x h1 h2 h3 h
  · exact hB x h1 h2 h3 h
end OMA.R_oeis_a067843_R1_H2_R1_H3_R1_H1_R1_H1_R1
