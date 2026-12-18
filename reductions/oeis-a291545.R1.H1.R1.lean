import OMAReductions.R_oeis_a291545_R1
import Mathlib

open OMA.S_oeis_a291545

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a291545_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 6 < n → n = 7 → (A104138 ((n + 1) / 2) + (n + 1) / 2) ∈ {k : ℕ | Admissible n k}
def H2 : Prop := ∀ n : ℕ, 6 < n → n ≠ 7 → (A104138 ((n + 1) / 2) + (n + 1) / 2) ∈ {k : ℕ | Admissible n k}
theorem main : H1 → H2 → OMA.R_oeis_a291545_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 7
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a291545_R1_H1_R1
