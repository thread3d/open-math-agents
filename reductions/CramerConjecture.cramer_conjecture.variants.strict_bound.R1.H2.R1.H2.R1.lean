import OMAReductions.R_CramerConjecture_cramer_conjecture_variants_strict_bound_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_CramerConjecture_cramer_conjecture_variants_strict_bound_R1_H2_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 50 ≤ n → n = 50 → (Nat.nth Nat.Prime (n + 1) : ℝ) < (Nat.nth Nat.Prime n : ℝ) + (Real.log (Nat.nth Nat.Prime n : ℝ)) ^ 2
def H2 : Prop := ∀ n : ℕ, 50 ≤ n → n ≠ 50 → (Nat.nth Nat.Prime (n + 1) : ℝ) < (Nat.nth Nat.Prime n : ℝ) + (Real.log (Nat.nth Nat.Prime n : ℝ)) ^ 2
theorem main : H1 → H2 → OMA.R_CramerConjecture_cramer_conjecture_variants_strict_bound_R1_H2_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 50
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_CramerConjecture_cramer_conjecture_variants_strict_bound_R1_H2_R1_H2_R1
