import OMAReductions.R_oeis_a075409_R1
import Mathlib

open OMA.S_oeis_a075409

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a075409_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 8 < n → n = 9 → ∃ m : ℕ, m < n.factorial ∧ Nat.Prime (n.factorial - m) ∧ Nat.Prime (n.factorial + m)
def H2 : Prop := ∀ n : ℕ, 8 < n → n ≠ 9 → ∃ m : ℕ, m < n.factorial ∧ Nat.Prime (n.factorial - m) ∧ Nat.Prime (n.factorial + m)
theorem main : H1 → H2 → OMA.R_oeis_a075409_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 9
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a075409_R1_H2_R1
