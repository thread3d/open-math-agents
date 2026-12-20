import OMAReductions.R_OeisA182126_conjecture1_R1
import Mathlib

open OeisA182126
open Finset

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA182126_conjecture1_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 61 < n → n = 62 → (prime (n+2) - prime n) * (prime (n+2) - prime (n+1)) < prime (n+2)
def H2 : Prop := ∀ n : ℕ, 61 < n → n ≠ 62 → (prime (n+2) - prime n) * (prime (n+2) - prime (n+1)) < prime (n+2)
theorem main : H1 → H2 → OMA.R_OeisA182126_conjecture1_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 62
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_OeisA182126_conjecture1_R1_H1_R1
