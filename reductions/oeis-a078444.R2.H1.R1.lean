import OMAReductions.R_oeis_a078444_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a078444_R2_H1_R1

def H1 : Prop := ∀ n : ℕ, 50 ≤ n → n = 50 → Real.sqrt ((n + 1).nth Nat.Prime) - Real.sqrt (n.nth Nat.Prime) < 1
def H2 : Prop := ∀ n : ℕ, 50 ≤ n → n ≠ 50 → Real.sqrt ((n + 1).nth Nat.Prime) - Real.sqrt (n.nth Nat.Prime) < 1
theorem main : H1 → H2 → OMA.R_oeis_a078444_R2.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 50
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a078444_R2_H1_R1
