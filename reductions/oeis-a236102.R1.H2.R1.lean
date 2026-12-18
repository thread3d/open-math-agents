import OMAReductions.R_oeis_a236102_R1
import Mathlib

open OMA.S_oeis_a236102

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a236102_R1_H2_R1

def H1 : Prop := ∀ m : ℕ, 1 ≤ m → m = 1 → Fintype.card (Nat.Partition m) < Fintype.card (Nat.Partition (m + 1))
def H2 : Prop := ∀ m : ℕ, 1 ≤ m → m ≠ 1 → Fintype.card (Nat.Partition m) < Fintype.card (Nat.Partition (m + 1))
theorem main : H1 → H2 → OMA.R_oeis_a236102_R1.H2 := by
  intro hA hB m
  intro h1
  by_cases h : m = 1
  · exact hA m h1 h
  · exact hB m h1 h
end OMA.R_oeis_a236102_R1_H2_R1
