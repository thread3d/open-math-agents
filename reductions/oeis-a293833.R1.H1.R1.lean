import OMAReductions.R_oeis_a293833_R1
import Mathlib

open OMA.S_oeis_a293833

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a293833_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 16≤n → n<1024 → n = 16 → 2 ≤ ((Finset.Ioo (b n) (b (n+1))).filter Nat.Prime).card
def H2 : Prop := ∀ n : ℕ, 16≤n → n<1024 → n ≠ 16 → 2 ≤ ((Finset.Ioo (b n) (b (n+1))).filter Nat.Prime).card
theorem main : H1 → H2 → OMA.R_oeis_a293833_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 16
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a293833_R1_H1_R1
