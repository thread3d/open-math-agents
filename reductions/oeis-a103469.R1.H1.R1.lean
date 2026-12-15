import OMAReductions.R_oeis_a103469_R1
import Mathlib

open OMA.S_oeis_a103469

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a103469_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 3 < n → n = 4 → n - (n / 2 + (((n - 1) / 3 + 1) / 2)) + 1 ≤ Nat.card (graph n).ConnectedComponent
def H2 : Prop := ∀ n : ℕ, 3 < n → n ≠ 4 → n - (n / 2 + (((n - 1) / 3 + 1) / 2)) + 1 ≤ Nat.card (graph n).ConnectedComponent
theorem main : H1 → H2 → OMA.R_oeis_a103469_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 4
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a103469_R1_H1_R1
