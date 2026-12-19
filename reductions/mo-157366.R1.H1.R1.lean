import OMAReductions.R_mo_157366_R1
import Mathlib

open OMA.S_mo_157366 (primorial' S)

/-! Split at the least admissible value. -/

namespace OMA.R_mo_157366_R1_H1_R1

def H1 : Prop := ∀ M : ℕ, 1 ≤ M → M = 1 → (∑ a ∈ (primorial' M).divisors, ∑ b ∈ ((primorial' M).divisors.erase a).filter (fun b => min a b / Nat.gcd a b ≤ (2 : ℕ) ^ M), 1 / |Real.log a - Real.log b|) ≤ ((2 : ℝ) ^ M) ^ 2 * ((2 : ℝ) ^ M + 1)
def H2 : Prop := ∀ M : ℕ, 1 ≤ M → M ≠ 1 → (∑ a ∈ (primorial' M).divisors, ∑ b ∈ ((primorial' M).divisors.erase a).filter (fun b => min a b / Nat.gcd a b ≤ (2 : ℕ) ^ M), 1 / |Real.log a - Real.log b|) ≤ ((2 : ℝ) ^ M) ^ 2 * ((2 : ℝ) ^ M + 1)
theorem main : H1 → H2 → OMA.R_mo_157366_R1.H1 := by
  intro hA hB M
  intro h1
  by_cases h : M = 1
  · exact hA M h1 h
  · exact hB M h1 h
end OMA.R_mo_157366_R1_H1_R1
