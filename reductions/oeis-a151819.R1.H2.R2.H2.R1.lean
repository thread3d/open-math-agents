import OMAReductions.R_oeis_a151819_R1_H2_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a151819_R1_H2_R2_H2_R1

def H1 : Prop := ∀ t : ℕ, 4096 ≤ t → t = 4096 → 3*(t : ℝ)/(5*Real.log t) < (((Nat.primesLE (2*t) \ Nat.primesLE t).card : ℕ) : ℝ)
def H2 : Prop := ∀ t : ℕ, 4096 ≤ t → t ≠ 4096 → 3*(t : ℝ)/(5*Real.log t) < (((Nat.primesLE (2*t) \ Nat.primesLE t).card : ℕ) : ℝ)
theorem main : H1 → H2 → OMA.R_oeis_a151819_R1_H2_R2.H2 := by
  intro hA hB t
  intro h1
  by_cases h : t = 4096
  · exact hA t h1 h
  · exact hB t h1 h
end OMA.R_oeis_a151819_R1_H2_R2_H2_R1
