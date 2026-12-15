import OMAReductions.R_oeis_a290815_R1
import Mathlib

open OMA.S_oeis_a290815

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a290815_R1_H1_R1

def H1 : Prop := ∀ m : ℕ, 3 ≤ m → (m : ℤ) ^ 4 ∣ (OMA.S_oeis_a290815.H 1 m).num → m = 3 → (m : ℤ) ^ 3 ∣ (OMA.S_oeis_a290815.H 2 m).num
def H2 : Prop := ∀ m : ℕ, 3 ≤ m → (m : ℤ) ^ 4 ∣ (OMA.S_oeis_a290815.H 1 m).num → m ≠ 3 → (m : ℤ) ^ 3 ∣ (OMA.S_oeis_a290815.H 2 m).num
theorem main : H1 → H2 → OMA.R_oeis_a290815_R1.H1 := by
  intro hA hB m
  intro h1
  intro h2
  by_cases h : m = 3
  · exact hA m h1 h2 h
  · exact hB m h1 h2 h
end OMA.R_oeis_a290815_R1_H1_R1
