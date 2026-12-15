import OMAReductions.R_oeis_a235363_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a235363_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 1 ≤ n → ¬ (2 * n + 1).Prime → ¬ Squarefree (2 * n + 1) → n = 1 → (1 + ∑ k ∈ Finset.Icc 1 (2 * n), k ^ (2 * n)) % (2 * n + 1) ≠ 0
def H2 : Prop := ∀ n : ℕ, 1 ≤ n → ¬ (2 * n + 1).Prime → ¬ Squarefree (2 * n + 1) → n ≠ 1 → (1 + ∑ k ∈ Finset.Icc 1 (2 * n), k ^ (2 * n)) % (2 * n + 1) ≠ 0
theorem main : H1 → H2 → OMA.R_oeis_a235363_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  by_cases h : n = 1
  · exact hA n h1 h2 h3 h
  · exact hB n h1 h2 h3 h
end OMA.R_oeis_a235363_R1_H1_R1
