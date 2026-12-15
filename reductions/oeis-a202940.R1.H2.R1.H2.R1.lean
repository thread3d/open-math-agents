import OMAReductions.R_oeis_a202940_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a202940_R1_H2_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 3000000 < n → ¬ 10 ∣ n → (Nat.digits 10 (n ^ 3)).toFinset.card ≤ 3 → 0 ∉ Nat.digits 10 (n ^ 3) → n = 3000001 → False
def H2 : Prop := ∀ n : ℕ, 3000000 < n → ¬ 10 ∣ n → (Nat.digits 10 (n ^ 3)).toFinset.card ≤ 3 → 0 ∉ Nat.digits 10 (n ^ 3) → n ≠ 3000001 → False
theorem main : H1 → H2 → OMA.R_oeis_a202940_R1_H2_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  intro h4
  by_cases h : n = 3000001
  · exact hA n h1 h2 h3 h4 h
  · exact hB n h1 h2 h3 h4 h
end OMA.R_oeis_a202940_R1_H2_R1_H2_R1
