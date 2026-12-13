import OMAReductions.R_oeis_a276465_R1
import Mathlib

open OMA.S_oeis_a276465

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a276465_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 100 < n → 0 < n → n = 1 → ((∃ z : ℤ, S n = z) ↔ n = 16450)
def H2 : Prop := ∀ n : ℕ, 100 < n → 0 < n → n ≠ 1 → ((∃ z : ℤ, S n = z) ↔ n = 16450)
theorem main : H1 → H2 → OMA.R_oeis_a276465_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a276465_R1_H2_R1
