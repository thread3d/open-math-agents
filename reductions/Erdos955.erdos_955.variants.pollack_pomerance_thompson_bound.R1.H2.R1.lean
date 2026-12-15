import OMAReductions.R_Erdos955_erdos_955_variants_pollack_pomerance_thompson_bound_R1
import Mathlib

open Filter Topology

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos955_erdos_955_variants_pollack_pomerance_thompson_bound_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 1 ≤ n → n = 1 → (ArithmeticFunction.sigma 1 n : ℝ) ≤ n * (1 + Real.log n)
def H2 : Prop := ∀ n : ℕ, 1 ≤ n → n ≠ 1 → (ArithmeticFunction.sigma 1 n : ℝ) ≤ n * (1 + Real.log n)
theorem main : H1 → H2 → OMA.R_Erdos955_erdos_955_variants_pollack_pomerance_thompson_bound_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_Erdos955_erdos_955_variants_pollack_pomerance_thompson_bound_R1_H2_R1
