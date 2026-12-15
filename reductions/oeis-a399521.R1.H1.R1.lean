import OMAReductions.R_oeis_a399521_R1
import Mathlib

open OMA.S_oeis_a399521

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a399521_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 64 ≤ n → (n+1).log2 = n.log2 → (a n / (2^(n.log2+1))) ≠ 1 → n = 64 → (a n / (2^(n.log2+1))) ∣ (a (n+1) / (2^((n+1).log2+1)))
def H2 : Prop := ∀ n : ℕ, 64 ≤ n → (n+1).log2 = n.log2 → (a n / (2^(n.log2+1))) ≠ 1 → n ≠ 64 → (a n / (2^(n.log2+1))) ∣ (a (n+1) / (2^((n+1).log2+1)))
theorem main : H1 → H2 → OMA.R_oeis_a399521_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  by_cases h : n = 64
  · exact hA n h1 h2 h3 h
  · exact hB n h1 h2 h3 h
end OMA.R_oeis_a399521_R1_H1_R1
