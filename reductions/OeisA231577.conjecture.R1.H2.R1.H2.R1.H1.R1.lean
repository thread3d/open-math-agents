import OMAReductions.R_OeisA231577_conjecture_R1_H2_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA231577_conjecture_R1_H2_R1_H2_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 20004 < n → n ≤ 60000 → n ∉ ([25291, 28348, 38891, 48568] : List ℕ) → n = 20005 → 0 < OeisA231577.a n
def H2 : Prop := ∀ n : ℕ, 20004 < n → n ≤ 60000 → n ∉ ([25291, 28348, 38891, 48568] : List ℕ) → n ≠ 20005 → 0 < OeisA231577.a n
theorem main : H1 → H2 → OMA.R_OeisA231577_conjecture_R1_H2_R1_H2_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  by_cases h : n = 20005
  · exact hA n h1 h2 h3 h
  · exact hB n h1 h2 h3 h
end OMA.R_OeisA231577_conjecture_R1_H2_R1_H2_R1_H1_R1
