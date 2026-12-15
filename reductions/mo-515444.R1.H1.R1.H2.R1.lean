import OMAReductions.R_mo_515444_R1_H1_R1
import Mathlib

open Finset

/-! Split at the least admissible value. -/

namespace OMA.R_mo_515444_R1_H1_R1_H2_R1

def H1 : Prop := ∀ m : ℕ, 2 < m → m % 12 = 2 → ¬ m.Prime → m % 156 ∈ ({2, 74, 98, 110} : Finset ℕ) → m = 3 → (∑ j ∈ range (m+1), (-1 : ℤ)^j * Nat.stirlingSecond m j) ≠ 0
def H2 : Prop := ∀ m : ℕ, 2 < m → m % 12 = 2 → ¬ m.Prime → m % 156 ∈ ({2, 74, 98, 110} : Finset ℕ) → m ≠ 3 → (∑ j ∈ range (m+1), (-1 : ℤ)^j * Nat.stirlingSecond m j) ≠ 0
theorem main : H1 → H2 → OMA.R_mo_515444_R1_H1_R1.H2 := by
  intro hA hB m
  intro h1
  intro h2
  intro h3
  intro h4
  by_cases h : m = 3
  · exact hA m h1 h2 h3 h4 h
  · exact hB m h1 h2 h3 h4 h
end OMA.R_mo_515444_R1_H1_R1_H2_R1
