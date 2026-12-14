import OMAReductions.R_oeis_a356751_R2
import Mathlib

open OMA.S_oeis_a356751

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a356751_R2_H2_R1

def H1 : Prop := ∀ m : ℕ, Odd m → ¬ 3 ∣ m → 377 < m → m = 378 → ¬ T m
def H2 : Prop := ∀ m : ℕ, Odd m → ¬ 3 ∣ m → 377 < m → m ≠ 378 → ¬ T m
theorem main : H1 → H2 → OMA.R_oeis_a356751_R2.H2 := by
  intro hA hB m
  intro h1
  intro h2
  intro h3
  by_cases h : m = 378
  · exact hA m h1 h2 h3 h
  · exact hB m h1 h2 h3 h
end OMA.R_oeis_a356751_R2_H2_R1
