import OMAReductions.R_OeisA261307_conjecture_R1_H1_R2
import Mathlib

open OeisA261307

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA261307_conjecture_R1_H1_R2_H2_R1

def H1 : Prop := ∀ m : ℕ, 3 ≤ m → a (m-1) = 0 → Nat.minFac (7*m + 6 + 7*(a m)) ≤ a m → m = 3 → 2*(a m) > 7*m + 6 + 9*Nat.minFac (7*m + 6 + 7*(a m))
def H2 : Prop := ∀ m : ℕ, 3 ≤ m → a (m-1) = 0 → Nat.minFac (7*m + 6 + 7*(a m)) ≤ a m → m ≠ 3 → 2*(a m) > 7*m + 6 + 9*Nat.minFac (7*m + 6 + 7*(a m))
theorem main : H1 → H2 → OMA.R_OeisA261307_conjecture_R1_H1_R2.H2 := by
  intro hA hB m
  intro h1
  intro h2
  intro h3
  by_cases h : m = 3
  · exact hA m h1 h2 h3 h
  · exact hB m h1 h2 h3 h
end OMA.R_OeisA261307_conjecture_R1_H1_R2_H2_R1
