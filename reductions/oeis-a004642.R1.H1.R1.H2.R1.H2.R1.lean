import OMAReductions.R_oeis_a004642_R1_H1_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a004642_R1_H1_R1_H2_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 15 < n → n % 39366 ∈ [1930, 16510, 19426, 25258, 28174, 29632, 32548, 38380, 476, 1934, 4850, 6308, 15056, 19430, 26720, 31094, 7808, 9266, 12182, 13640, 20930, 22388, 25304, 26762, 550, 4924, 7840, 13672, 16588, 20962, 29710, 31168] → n = 16 → 0 ∈ Nat.digits 3 (2 ^ n)
def H2 : Prop := ∀ n : ℕ, 15 < n → n % 39366 ∈ [1930, 16510, 19426, 25258, 28174, 29632, 32548, 38380, 476, 1934, 4850, 6308, 15056, 19430, 26720, 31094, 7808, 9266, 12182, 13640, 20930, 22388, 25304, 26762, 550, 4924, 7840, 13672, 16588, 20962, 29710, 31168] → n ≠ 16 → 0 ∈ Nat.digits 3 (2 ^ n)
theorem main : H1 → H2 → OMA.R_oeis_a004642_R1_H1_R1_H2_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 16
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a004642_R1_H1_R1_H2_R1_H2_R1
