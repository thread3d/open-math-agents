import OMAReductions.R_oeis_a338423_R1
import Mathlib

open OMA.S_oeis_a338423

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a338423_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 3 ≤ n → n ≤ 642 → n = 3 → (rayEdges n).Finite ∧ ({e ∈ rayEdges n | ¬ Bornology.IsBounded e}.ncard : ℤ) = 4 * (n : ℤ) - (if n % 2 = 0 then 4 else 0) - (if n % 8 = 0 then 8 else 0)
def H2 : Prop := ∀ n : ℕ, 3 ≤ n → n ≤ 642 → n ≠ 3 → (rayEdges n).Finite ∧ ({e ∈ rayEdges n | ¬ Bornology.IsBounded e}.ncard : ℤ) = 4 * (n : ℤ) - (if n % 2 = 0 then 4 else 0) - (if n % 8 = 0 then 8 else 0)
theorem main : H1 → H2 → OMA.R_oeis_a338423_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 3
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a338423_R1_H1_R1
