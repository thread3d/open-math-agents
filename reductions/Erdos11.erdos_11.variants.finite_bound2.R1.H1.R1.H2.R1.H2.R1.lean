import OMAReductions.R_Erdos11_erdos_11_variants_finite_bound2_R1_H1_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_Erdos11_erdos_11_variants_finite_bound2_R1_H1_R1_H2_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, Odd n → 2 ^ 40 ≤ n → n < 2 ^ 50 → 3 ∣ n → ∀ p : Fin 13 → ℕ, Function.Injective p → (∀ i, (p i).Prime ∧ 3 < p i ∧ p i < 2 ^ 25 ∧ p i ^ 2 ∣ n - 2 ^ (i.val + 1)) → n = 1 → False
def H2 : Prop := ∀ n : ℕ, Odd n → 2 ^ 40 ≤ n → n < 2 ^ 50 → 3 ∣ n → ∀ p : Fin 13 → ℕ, Function.Injective p → (∀ i, (p i).Prime ∧ 3 < p i ∧ p i < 2 ^ 25 ∧ p i ^ 2 ∣ n - 2 ^ (i.val + 1)) → n ≠ 1 → False
theorem main : H1 → H2 → OMA.R_Erdos11_erdos_11_variants_finite_bound2_R1_H1_R1_H2_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  intro h4
  intro h5
  intro h6
  intro h7
  by_cases h : n = 1
  · exact hA n h1 h2 h3 h4 h5 h6 h7 h
  · exact hB n h1 h2 h3 h4 h5 h6 h7 h
end OMA.R_Erdos11_erdos_11_variants_finite_bound2_R1_H1_R1_H2_R1_H2_R1
