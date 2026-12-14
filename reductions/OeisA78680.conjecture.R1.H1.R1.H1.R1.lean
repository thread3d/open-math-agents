import OMAReductions.R_OeisA78680_conjecture_R1_H1_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA78680_conjecture_R1_H1_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 5 ≤ k → k < 20 → k = 5 → ¬ (Nat.fermatNumber k).Prime
def H2 : Prop := ∀ k : ℕ, 5 ≤ k → k < 20 → k ≠ 5 → ¬ (Nat.fermatNumber k).Prime
theorem main : H1 → H2 → OMA.R_OeisA78680_conjecture_R1_H1_R1.H1 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 5
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_OeisA78680_conjecture_R1_H1_R1_H1_R1
