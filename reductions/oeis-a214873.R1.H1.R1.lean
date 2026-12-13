import OMAReductions.R_oeis_a214873_R1
import Mathlib

open OMA.S_oeis_a214873

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a214873_R1_H1_R1

def H1 : Prop := ∀ m : ℕ, IsHighlyComposite m → 60 ≤ m → m = 60 → 60 ∣ m
def H2 : Prop := ∀ m : ℕ, IsHighlyComposite m → 60 ≤ m → m ≠ 60 → 60 ∣ m
theorem main : H1 → H2 → OMA.R_oeis_a214873_R1.H1 := by
  intro hA hB m
  intro h1
  intro h2
  by_cases h : m = 60
  · exact hA m h1 h2 h
  · exact hB m h1 h2 h
end OMA.R_oeis_a214873_R1_H1_R1
