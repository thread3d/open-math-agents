import OMAReductions.R_oeis_a034878_R1_H1_R1_H1_R1
import Mathlib

open OMA.R_oeis_a034878_R1_H1_R1

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a034878_R1_H1_R1_H1_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 0 < n → (∀ p : ℕ, p.Prime → p ∣ n * (n + 1) → p ≤ 19) → n = 1 → n ≤ 11859210
def H2 : Prop := ∀ n : ℕ, 0 < n → (∀ p : ℕ, p.Prime → p ∣ n * (n + 1) → p ≤ 19) → n ≠ 1 → n ≤ 11859210
theorem main : H1 → H2 → OMA.R_oeis_a034878_R1_H1_R1_H1_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a034878_R1_H1_R1_H1_R1_H1_R1
