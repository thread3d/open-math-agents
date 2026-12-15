import OMAReductions.R_oeis_a055030_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a055030_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 2 ≤ n → ¬ n.Prime → ¬ Squarefree n → n = 2 → ¬ n ∣ ∑ m ∈ Finset.Icc 1 (n - 1), m ^ (n - 1) + 1
def H2 : Prop := ∀ n : ℕ, 2 ≤ n → ¬ n.Prime → ¬ Squarefree n → n ≠ 2 → ¬ n ∣ ∑ m ∈ Finset.Icc 1 (n - 1), m ^ (n - 1) + 1
theorem main : H1 → H2 → OMA.R_oeis_a055030_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  by_cases h : n = 2
  · exact hA n h1 h2 h3 h
  · exact hB n h1 h2 h3 h
end OMA.R_oeis_a055030_R1_H1_R1
