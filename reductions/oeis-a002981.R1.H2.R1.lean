import OMAReductions.R_oeis_a002981_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a002981_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 2 < n → ¬ (n + 1).Prime → ¬ (n + 2).Prime → (Nat.factorial n + 1).Prime → n = 3 → ¬ (Nat.factorial (n + 1) + 1).Prime
def H2 : Prop := ∀ n : ℕ, 2 < n → ¬ (n + 1).Prime → ¬ (n + 2).Prime → (Nat.factorial n + 1).Prime → n ≠ 3 → ¬ (Nat.factorial (n + 1) + 1).Prime
theorem main : H1 → H2 → OMA.R_oeis_a002981_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  intro h4
  by_cases h : n = 3
  · exact hA n h1 h2 h3 h4 h
  · exact hB n h1 h2 h3 h4 h
end OMA.R_oeis_a002981_R1_H2_R1
