import OMAReductions.R_PoincareConjecture_poincare_conjecture_variants_smooth_other_cases_R1_H2_R1_H1_R1
import Mathlib

open PoincareConjecture

/-! Split at the least admissible value. -/

namespace OMA.R_PoincareConjecture_poincare_conjecture_variants_smooth_other_cases_R1_H2_R1_H1_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 4 < n → n ≤ 100 → n % 2 = 0 → n ≠ 6 → n ≠ 12 → n ≠ 56 → n = 5 → ¬ SmoothConjectureFor.{0} n
def H2 : Prop := ∀ n : ℕ, 4 < n → n ≤ 100 → n % 2 = 0 → n ≠ 6 → n ≠ 12 → n ≠ 56 → n ≠ 5 → ¬ SmoothConjectureFor.{0} n
theorem main : H1 → H2 → OMA.R_PoincareConjecture_poincare_conjecture_variants_smooth_other_cases_R1_H2_R1_H1_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  intro h4
  intro h5
  intro h6
  by_cases h : n = 5
  · exact hA n h1 h2 h3 h4 h5 h6 h
  · exact hB n h1 h2 h3 h4 h5 h6 h
end OMA.R_PoincareConjecture_poincare_conjecture_variants_smooth_other_cases_R1_H2_R1_H1_R1_H1_R1
