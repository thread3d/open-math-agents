import OMAReductions.R_OeisA250131_conjecture_2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA250131_conjecture_2_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 79 < n → n ∈ OeisA250131.sievedIndices → n = 80 → (OeisA250131.b n).Prime
def H2 : Prop := ∀ n : ℕ, 79 < n → n ∈ OeisA250131.sievedIndices → n ≠ 80 → (OeisA250131.b n).Prime
theorem main : H1 → H2 → OMA.R_OeisA250131_conjecture_2_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 80
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_OeisA250131_conjecture_2_R1_H2_R1
