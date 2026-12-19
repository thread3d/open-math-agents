import OMAReductions.R_oeis_a078444_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a078444_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 50 < n → n = 51 → Real.sqrt ((Nat.nth Nat.Prime n : ℝ) * (Nat.nth Nat.Prime (n + 1) : ℝ)) > ((Nat.nth Nat.Prime n : ℝ) + (Nat.nth Nat.Prime (n + 1) : ℝ)) / 2 - 1
def H2 : Prop := ∀ n : ℕ, 50 < n → n ≠ 51 → Real.sqrt ((Nat.nth Nat.Prime n : ℝ) * (Nat.nth Nat.Prime (n + 1) : ℝ)) > ((Nat.nth Nat.Prime n : ℝ) + (Nat.nth Nat.Prime (n + 1) : ℝ)) / 2 - 1
theorem main : H1 → H2 → OMA.R_oeis_a078444_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 51
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a078444_R1_H2_R1
