import OMAReductions.R_mo_224254_R1
import Mathlib

open OMA.S_mo_224254

/-! Split at the least admissible value. -/

namespace OMA.R_mo_224254_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 100 < n → n = 101 → (pi2 n : ℝ) - 2 * twinConst * ∫ x in (2 : ℝ)..n, 1 / Real.log x ^ 2 < Real.log (n + 2) ^ 2 * Real.sqrt (n + 2)
def H2 : Prop := ∀ n : ℕ, 100 < n → n ≠ 101 → (pi2 n : ℝ) - 2 * twinConst * ∫ x in (2 : ℝ)..n, 1 / Real.log x ^ 2 < Real.log (n + 2) ^ 2 * Real.sqrt (n + 2)
theorem main : H1 → H2 → OMA.R_mo_224254_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 101
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_mo_224254_R1_H1_R1
