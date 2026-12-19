import OMAReductions.R_oeis_a282013_R2
import Mathlib

open OMA.S_oeis_a282013

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a282013_R2_H2_R1

def H1 : Prop := ∀ n : ℕ, 1039 < n → ¬ 16 ∣ n → n = 1041 → {t : ℕ × ℤ × ℕ × ℕ | IsSquare t.1 ∧ IsSquare (49*(t.1:ℤ)+48*t.2.1) ∧ t.2.1.natAbs ≤ t.2.2.1 ∧ 2*t.1^2+t.2.1.natAbs^2+t.2.2.1^2+2*t.2.2.2^2 = 2*n}.Nontrivial
def H2 : Prop := ∀ n : ℕ, 1039 < n → ¬ 16 ∣ n → n ≠ 1041 → {t : ℕ × ℤ × ℕ × ℕ | IsSquare t.1 ∧ IsSquare (49*(t.1:ℤ)+48*t.2.1) ∧ t.2.1.natAbs ≤ t.2.2.1 ∧ 2*t.1^2+t.2.1.natAbs^2+t.2.2.1^2+2*t.2.2.2^2 = 2*n}.Nontrivial
theorem main : H1 → H2 → OMA.R_oeis_a282013_R2.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1041
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a282013_R2_H2_R1
