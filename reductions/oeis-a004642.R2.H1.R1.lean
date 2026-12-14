import OMAReductions.R_oeis_a004642_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a004642_R2_H1_R1

def H1 : Prop := ∀ n : ℕ, 15 < n → n ≤ 1457 → n = 16 → 0 ∈ Nat.digits 3 (2 ^ n)
def H2 : Prop := ∀ n : ℕ, 15 < n → n ≤ 1457 → n ≠ 16 → 0 ∈ Nat.digits 3 (2 ^ n)
theorem main : H1 → H2 → OMA.R_oeis_a004642_R2.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 16
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a004642_R2_H1_R1
