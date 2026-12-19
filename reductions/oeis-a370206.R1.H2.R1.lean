import OMAReductions.R_oeis_a370206_R1
import Mathlib

open OMA.S_oeis_a370206
open scoped BigOperators
open OMA.S_oeis_a370206 A370206Work

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a370206_R1_H2_R1

def H1 : Prop := ∀ t : ℕ, 0 < t → t = 1 → ((pattern (t*(t+1)/2 : ℕ) = [1,2,1,0,1,2,1] ∧ MeetsAtDiagonal (t*(t+1)/2 : ℕ)) ↔ ∃ a p : ℕ, p.Prime ∧ p % 2 = 1 ∧ p < 2^(a+1) ∧ t = 2^(a+1)*p ∧ (t+1).Prime)
def H2 : Prop := ∀ t : ℕ, 0 < t → t ≠ 1 → ((pattern (t*(t+1)/2 : ℕ) = [1,2,1,0,1,2,1] ∧ MeetsAtDiagonal (t*(t+1)/2 : ℕ)) ↔ ∃ a p : ℕ, p.Prime ∧ p % 2 = 1 ∧ p < 2^(a+1) ∧ t = 2^(a+1)*p ∧ (t+1).Prime)
theorem main : H1 → H2 → OMA.R_oeis_a370206_R1.H2 := by
  intro hA hB t
  intro h1
  by_cases h : t = 1
  · exact hA t h1 h
  · exact hB t h1 h
end OMA.R_oeis_a370206_R1_H2_R1
