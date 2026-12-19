import OMAReductions.R_mo_314495_R1
import Mathlib

open OMA.S_mo_314495 (Orders valid cut count construction)
open OMA.S_mo_314495.General
open scoped Classical

/-! Split at the least admissible value. -/

namespace OMA.R_mo_314495_R1_H3_R1

def H1 : Prop := ∀ k : ℕ, 0 < k → k ≠ 2 → k = 1 → (1 / (k : ℝ)^k ≤ coefficient k ∧ (∀ m : ℕ, 0 < m → templateDensity k m ≤ coefficient k ∧ coefficient k ≤ templateDensity k m + (k : ℝ)^2 / m) ∧ (∀ (n : ℕ) (s : Orders k n), 0 < n → valid s → (count s : ℝ) ≤ coefficient k * (n : ℝ)^k + ((k : ℝ)^2 + 1) * (n : ℝ)^(k - 1)))
def H2 : Prop := ∀ k : ℕ, 0 < k → k ≠ 2 → k ≠ 1 → (1 / (k : ℝ)^k ≤ coefficient k ∧ (∀ m : ℕ, 0 < m → templateDensity k m ≤ coefficient k ∧ coefficient k ≤ templateDensity k m + (k : ℝ)^2 / m) ∧ (∀ (n : ℕ) (s : Orders k n), 0 < n → valid s → (count s : ℝ) ≤ coefficient k * (n : ℝ)^k + ((k : ℝ)^2 + 1) * (n : ℝ)^(k - 1)))
theorem main : H1 → H2 → OMA.R_mo_314495_R1.H3 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 1
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_mo_314495_R1_H3_R1
