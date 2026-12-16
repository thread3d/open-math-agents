import OMAReductions.R_mo_346585_R1
import Mathlib

open OMA.S_mo_346585

/-! Split at the least admissible value. -/

namespace OMA.R_mo_346585_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 1 ≤ n → n = 1 → ((if Even n then 1 / 2 else 1 / 2 - 1 / (2 * (n : ℝ) ^ 2)) ∈ {t : ℝ | ∃ x y : Fin n → ℝ, (∀ i, 0 ≤ x i ∧ x i ≤ 1) ∧ (∀ i, 0 ≤ y i ∧ y i ≤ 1) ∧ t = H (A x) (A y) - A (fun i => H (x i) (y i))})
def H2 : Prop := ∀ n : ℕ, 1 ≤ n → n ≠ 1 → ((if Even n then 1 / 2 else 1 / 2 - 1 / (2 * (n : ℝ) ^ 2)) ∈ {t : ℝ | ∃ x y : Fin n → ℝ, (∀ i, 0 ≤ x i ∧ x i ≤ 1) ∧ (∀ i, 0 ≤ y i ∧ y i ≤ 1) ∧ t = H (A x) (A y) - A (fun i => H (x i) (y i))})
theorem main : H1 → H2 → OMA.R_mo_346585_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_mo_346585_R1_H1_R1
