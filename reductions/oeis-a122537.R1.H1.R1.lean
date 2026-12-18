import OMAReductions.R_oeis_a122537_R1
import Mathlib

open OMA.S_oeis_a122537

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a122537_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 1 ≤ n → n ≤ 20 → n = 1 → (n ^ 2 ∣ a n ↔ n ∈ ({1, 2, 4, 5, 10} : Finset ℕ))
def H2 : Prop := ∀ n : ℕ, 1 ≤ n → n ≤ 20 → n ≠ 1 → (n ^ 2 ∣ a n ↔ n ∈ ({1, 2, 4, 5, 10} : Finset ℕ))
theorem main : H1 → H2 → OMA.R_oeis_a122537_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a122537_R1_H1_R1
