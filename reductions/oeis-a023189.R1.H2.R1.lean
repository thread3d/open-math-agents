import OMAReductions.R_oeis_a023189_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a023189_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 2 ≤ n → n ≤ 4 → n = 2 → (∀ p : Finset ℕ, OMA.S_oeis_a023189.recurring (2 * n - 1) p ↔ p ∈ OMA.S_oeis_a023189.table n)
def H2 : Prop := ∀ n : ℕ, 2 ≤ n → n ≤ 4 → n ≠ 2 → (∀ p : Finset ℕ, OMA.S_oeis_a023189.recurring (2 * n - 1) p ↔ p ∈ OMA.S_oeis_a023189.table n)
theorem main : H1 → H2 → OMA.R_oeis_a023189_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 2
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a023189_R1_H2_R1
