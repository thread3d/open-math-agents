import OMAReductions.R_OeisA234809_conjecture_R1_H2_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA234809_conjecture_R1_H2_R1_H2_R1_H4_R1

def H1 : Prop := ∀ n : ℕ, 16000 < n → ¬ Even n → n = 16001 → (n-2).Prime ∨ ∃ r : ℕ, r.Prime ∧ 2 < r ∧ 2*r < n ∧ (n-(r+1)).Prime ∧ (2*(r+1)+1).Prime
def H2 : Prop := ∀ n : ℕ, 16000 < n → ¬ Even n → n ≠ 16001 → (n-2).Prime ∨ ∃ r : ℕ, r.Prime ∧ 2 < r ∧ 2*r < n ∧ (n-(r+1)).Prime ∧ (2*(r+1)+1).Prime
theorem main : H1 → H2 → OMA.R_OeisA234809_conjecture_R1_H2_R1_H2_R1.H4 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 16001
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_OeisA234809_conjecture_R1_H2_R1_H2_R1_H4_R1
