import OMAReductions.R_grid_prime_labeling_R1_H1_R1
import Mathlib

open OMA.S_grid_prime_labeling

/-! Split at the least admissible value. -/

namespace OMA.R_grid_prime_labeling_R1_H1_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 0 < n → n ≤ 4096 → n = 1 → ∃ t < n, (t = 0 ∨ (2*t+1).Prime) ∧ 2*n-(2*t+1) < (2*n+(2*t+1)).minFac
def H2 : Prop := ∀ n : ℕ, 0 < n → n ≤ 4096 → n ≠ 1 → ∃ t < n, (t = 0 ∨ (2*t+1).Prime) ∧ 2*n-(2*t+1) < (2*n+(2*t+1)).minFac
theorem main : H1 → H2 → OMA.R_grid_prime_labeling_R1_H1_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_grid_prime_labeling_R1_H1_R1_H1_R1
