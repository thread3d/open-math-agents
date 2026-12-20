import OMAReductions.R_oeis_a004642_R1_H1_R1_H4_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a004642_R1_H1_R1_H4_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 15 < n → n % 39366 ∈ [2672, 4130, 12878, 17252, 24542, 28916, 37664, 39122, 2696, 4154, 7070, 8528, 15818, 17276, 20192, 21650, 7100, 11474, 20222, 21680, 24596, 26054, 34802, 39176, 7156, 8614, 17362, 21736, 24652, 30484, 33400, 37774] → n = 16 → 0 ∈ Nat.digits 3 (2 ^ n)
def H2 : Prop := ∀ n : ℕ, 15 < n → n % 39366 ∈ [2672, 4130, 12878, 17252, 24542, 28916, 37664, 39122, 2696, 4154, 7070, 8528, 15818, 17276, 20192, 21650, 7100, 11474, 20222, 21680, 24596, 26054, 34802, 39176, 7156, 8614, 17362, 21736, 24652, 30484, 33400, 37774] → n ≠ 16 → 0 ∈ Nat.digits 3 (2 ^ n)
theorem main : H1 → H2 → OMA.R_oeis_a004642_R1_H1_R1_H4_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 16
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a004642_R1_H1_R1_H4_R1_H2_R1
