import OMAReductions.R_OeisA187759_conjecture_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA187759_conjecture_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 20000 < n → n ∉ ({211, 226, 541, 701} : Finset ℕ) → n = 20001 → OeisA187759.a n > 0
def H2 : Prop := ∀ n : ℕ, 20000 < n → n ∉ ({211, 226, 541, 701} : Finset ℕ) → n ≠ 20001 → OeisA187759.a n > 0
theorem main : H1 → H2 → OMA.R_OeisA187759_conjecture_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 20001
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_OeisA187759_conjecture_R1_H2_R1
