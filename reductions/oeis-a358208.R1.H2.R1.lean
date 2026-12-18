import OMAReductions.R_oeis_a358208_R1
import Mathlib

open OMA.S_oeis_a358208

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a358208_R1_H2_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 7 ≤ p → p = 7 → ∀ B : ℕ, ∃ n : ℕ, B ≤ n ∧ p ∣ aliquotTotal n
def H2 : Prop := ∀ p : ℕ, p.Prime → 7 ≤ p → p ≠ 7 → ∀ B : ℕ, ∃ n : ℕ, B ≤ n ∧ p ∣ aliquotTotal n
theorem main : H1 → H2 → OMA.R_oeis_a358208_R1.H2 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 7
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_oeis_a358208_R1_H2_R1
