import OMAReductions.R_OeisA182126_conjecture3_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA182126_conjecture3_R2_H3_R1

def H1 : Prop := ∀ n : ℕ, 0 < n → OeisA182126.prime n < 10000 → (OeisA182126.a n).Prime → n = 1 → OeisA182126.a n ∈ ([2, 7, 11, 13, 29] : List ℕ)
def H2 : Prop := ∀ n : ℕ, 0 < n → OeisA182126.prime n < 10000 → (OeisA182126.a n).Prime → n ≠ 1 → OeisA182126.a n ∈ ([2, 7, 11, 13, 29] : List ℕ)
theorem main : H1 → H2 → OMA.R_OeisA182126_conjecture3_R2.H3 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  by_cases h : n = 1
  · exact hA n h1 h2 h3 h
  · exact hB n h1 h2 h3 h
end OMA.R_OeisA182126_conjecture3_R2_H3_R1
