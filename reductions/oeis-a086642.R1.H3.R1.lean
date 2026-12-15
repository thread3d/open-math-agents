import OMAReductions.R_oeis_a086642_R1
import Mathlib

open OMA.S_oeis_a086642

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a086642_R1_H3_R1

def H1 : Prop := ∀ (n : ℕ), 2 < n → n = 3 → (∀ g : Equiv.Perm (Fin n), ∃ f : Fin (n-1) ↪ (Equiv.Perm (Fin n) → ℂ), ∀ i, IsIrrChar (f i) ∧ f i g ≠ 0)
def H2 : Prop := ∀ (n : ℕ), 2 < n → n ≠ 3 → (∀ g : Equiv.Perm (Fin n), ∃ f : Fin (n-1) ↪ (Equiv.Perm (Fin n) → ℂ), ∀ i, IsIrrChar (f i) ∧ f i g ≠ 0)
theorem main : H1 → H2 → OMA.R_oeis_a086642_R1.H3 := by
  intro hA hB n
  intro h1
  by_cases h : n = 3
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a086642_R1_H3_R1
