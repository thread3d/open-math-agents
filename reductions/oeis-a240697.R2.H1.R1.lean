import OMAReductions.R_oeis_a240697_R2
import Mathlib

open OMA.S_oeis_a240697

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a240697_R2_H1_R1

def H1 : Prop := ∀ n : ℕ, 1000 < n → 3 ∣ n → n ∉ listed → n = 1002 → a n = 2 ∨ a n = 4 ∨ a n = 6
def H2 : Prop := ∀ n : ℕ, 1000 < n → 3 ∣ n → n ∉ listed → n ≠ 1002 → a n = 2 ∨ a n = 4 ∨ a n = 6
theorem main : H1 → H2 → OMA.R_oeis_a240697_R2.H1 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  by_cases h : n = 1002
  · exact hA n h1 h2 h3 h
  · exact hB n h1 h2 h3 h
end OMA.R_oeis_a240697_R2_H1_R1
