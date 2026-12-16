import OMAReductions.R_PoincareConjecture_poincare_conjecture_variants_smooth_other_cases_R1_H2_R1_H2_R1
import Mathlib

open PoincareConjecture

/-! Split at the least admissible value. -/

namespace OMA.R_PoincareConjecture_poincare_conjecture_variants_smooth_other_cases_R1_H2_R1_H2_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 140 ≤ n → n ≤ 170 → n % 2 = 0 → n ≠ 176 → n = 140 → ¬ SmoothConjectureFor.{0} n
def H2 : Prop := ∀ n : ℕ, 140 ≤ n → n ≤ 170 → n % 2 = 0 → n ≠ 176 → n ≠ 140 → ¬ SmoothConjectureFor.{0} n
theorem main : H1 → H2 → OMA.R_PoincareConjecture_poincare_conjecture_variants_smooth_other_cases_R1_H2_R1_H2_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  intro h4
  by_cases h : n = 140
  · exact hA n h1 h2 h3 h4 h
  · exact hB n h1 h2 h3 h4 h
end OMA.R_PoincareConjecture_poincare_conjecture_variants_smooth_other_cases_R1_H2_R1_H2_R1_H1_R1
