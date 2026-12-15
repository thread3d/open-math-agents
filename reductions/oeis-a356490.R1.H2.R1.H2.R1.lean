import OMAReductions.R_oeis_a356490_R1_H2_R1
import Mathlib

open Matrix OMA.S_oeis_a356490

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a356490_R1_H2_R1_H2_R1

def H1 : Prop := ∀ m : ℕ, 3 ≤ m → m = 3 → (M m - Matrix.of (fun i j : Fin m => (Nat.nth Nat.Prime (m + m - 1 - i.val - j.val) : ℤ))).det.natAbs ≠ 1
def H2 : Prop := ∀ m : ℕ, 3 ≤ m → m ≠ 3 → (M m - Matrix.of (fun i j : Fin m => (Nat.nth Nat.Prime (m + m - 1 - i.val - j.val) : ℤ))).det.natAbs ≠ 1
theorem main : H1 → H2 → OMA.R_oeis_a356490_R1_H2_R1.H2 := by
  intro hA hB m
  intro h1
  by_cases h : m = 3
  · exact hA m h1 h
  · exact hB m h1 h
end OMA.R_oeis_a356490_R1_H2_R1_H2_R1
