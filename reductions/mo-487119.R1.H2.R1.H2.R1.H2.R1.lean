import OMAReductions.R_mo_487119_R1_H2_R1_H2_R1
import Mathlib

open OMA.S_mo_487119

/-! Split at the least admissible value. -/

namespace OMA.R_mo_487119_R1_H2_R1_H2_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, n % 2 = 1 → 1 < n → ¬ n.Prime → ¬ IsPrimePow n → (∀ q, q.Prime → q ∣ n → q % 3 = 1) → n = 2 → finalB n ≠ n
def H2 : Prop := ∀ n : ℕ, n % 2 = 1 → 1 < n → ¬ n.Prime → ¬ IsPrimePow n → (∀ q, q.Prime → q ∣ n → q % 3 = 1) → n ≠ 2 → finalB n ≠ n
theorem main : H1 → H2 → OMA.R_mo_487119_R1_H2_R1_H2_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  intro h4
  intro h5
  by_cases h : n = 2
  · exact hA n h1 h2 h3 h4 h5 h
  · exact hB n h1 h2 h3 h4 h5 h
end OMA.R_mo_487119_R1_H2_R1_H2_R1_H2_R1
