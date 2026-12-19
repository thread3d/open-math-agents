import OMAReductions.R_mo_67907_R1
import Mathlib

open OMA.S_mo_67907

/-! Split at the least admissible value. -/

namespace OMA.R_mo_67907_R1_H3_R1

def H1 : Prop := ∀ n : ℕ, 2 ≤ n → n = 2 → (Nat.nth Nat.Prime (n - 1) : ℝ) ≤ 2 * jlin (∏ i ∈ Finset.range (n - 1), Nat.nth Nat.Prime (i + 1))
def H2 : Prop := ∀ n : ℕ, 2 ≤ n → n ≠ 2 → (Nat.nth Nat.Prime (n - 1) : ℝ) ≤ 2 * jlin (∏ i ∈ Finset.range (n - 1), Nat.nth Nat.Prime (i + 1))
theorem main : H1 → H2 → OMA.R_mo_67907_R1.H3 := by
  intro hA hB n
  intro h1
  by_cases h : n = 2
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_mo_67907_R1_H3_R1
