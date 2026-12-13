import OMAReductions.R_OeisA51903_conjecture1_R1
import Mathlib

open OeisA51903

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA51903_conjecture1_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 1 < n → n.totient ∣ n-1 → n = 2 → OeisA51903.a n = 1
def H2 : Prop := ∀ n : ℕ, 1 < n → n.totient ∣ n-1 → n ≠ 2 → OeisA51903.a n = 1
theorem main : H1 → H2 → OMA.R_OeisA51903_conjecture1_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 2
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_OeisA51903_conjecture1_R1_H1_R1
