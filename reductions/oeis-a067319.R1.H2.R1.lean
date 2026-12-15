import OMAReductions.R_oeis_a067319_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a067319_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, (n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 ∨ n = 5 ∨ n = 6 ∨ n = 8 ∨ n = 10 ∨ n = 12) → n = 1 → (0 < n ∧ (n.totient ^ n.totient + 1).Prime)
def H2 : Prop := ∀ n : ℕ, (n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 ∨ n = 5 ∨ n = 6 ∨ n = 8 ∨ n = 10 ∨ n = 12) → n ≠ 1 → (0 < n ∧ (n.totient ^ n.totient + 1).Prime)
theorem main : H1 → H2 → OMA.R_oeis_a067319_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a067319_R1_H2_R1
