import OMAReductions.R_oeis_a273826_R2
import Mathlib

open OMA.S_oeis_a273826

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a273826_R2_H1_R1

def H1 : Prop := ∀ n : ℕ, 0 < n → ¬ 8 ∣ n → n ∉ ({1,14,56,91,184,329,355,1016} : Finset ℕ) → (¬ ∃ u v : ℕ, 0 < u ∧ 0 < v ∧ u^2+v^2=n) → n = 1 → 1 < a n
def H2 : Prop := ∀ n : ℕ, 0 < n → ¬ 8 ∣ n → n ∉ ({1,14,56,91,184,329,355,1016} : Finset ℕ) → (¬ ∃ u v : ℕ, 0 < u ∧ 0 < v ∧ u^2+v^2=n) → n ≠ 1 → 1 < a n
theorem main : H1 → H2 → OMA.R_oeis_a273826_R2.H1 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  intro h4
  by_cases h : n = 1
  · exact hA n h1 h2 h3 h4 h
  · exact hB n h1 h2 h3 h4 h
end OMA.R_oeis_a273826_R2_H1_R1
