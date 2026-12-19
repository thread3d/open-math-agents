import OMAReductions.R_oeis_a261993_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a261993_R1_H3_R1

def H1 : Prop := ∀ n : ℕ, 18 < n → n = 19 → ((Finset.Icc 1 n ×ˢ Finset.Icc 1 n).filter (fun p => p = (1, 1) ∨ (2 ≤ p.1 ∧ p.1 ≤ p.2 ∧ p ≠ (5, 5) ∧ p ≠ (18, 18) ∧ p ≠ (6, 18)))).card = n * (n - 1) / 2 - 2
def H2 : Prop := ∀ n : ℕ, 18 < n → n ≠ 19 → ((Finset.Icc 1 n ×ˢ Finset.Icc 1 n).filter (fun p => p = (1, 1) ∨ (2 ≤ p.1 ∧ p.1 ≤ p.2 ∧ p ≠ (5, 5) ∧ p ≠ (18, 18) ∧ p ≠ (6, 18)))).card = n * (n - 1) / 2 - 2
theorem main : H1 → H2 → OMA.R_oeis_a261993_R1.H3 := by
  intro hA hB n
  intro h1
  by_cases h : n = 19
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a261993_R1_H3_R1
