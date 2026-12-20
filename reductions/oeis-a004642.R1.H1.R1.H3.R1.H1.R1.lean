import OMAReductions.R_oeis_a004642_R1_H1_R1_H3_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a004642_R1_H1_R1_H3_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 15 < n → n % 39366 ∈ [5104, 6562, 15310, 19684, 22600, 28432, 31348, 35722, 734, 2192, 5108, 6566, 13856, 15314, 18230, 19688, 766, 9514, 13888, 16804, 22636, 25552, 29926, 38674, 838, 3754, 9586, 12502, 16876, 25624, 27082, 35830] → n = 16 → 0 ∈ Nat.digits 3 (2 ^ n)
def H2 : Prop := ∀ n : ℕ, 15 < n → n % 39366 ∈ [5104, 6562, 15310, 19684, 22600, 28432, 31348, 35722, 734, 2192, 5108, 6566, 13856, 15314, 18230, 19688, 766, 9514, 13888, 16804, 22636, 25552, 29926, 38674, 838, 3754, 9586, 12502, 16876, 25624, 27082, 35830] → n ≠ 16 → 0 ∈ Nat.digits 3 (2 ^ n)
theorem main : H1 → H2 → OMA.R_oeis_a004642_R1_H1_R1_H3_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 16
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a004642_R1_H1_R1_H3_R1_H1_R1
