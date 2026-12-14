import OMAReductions.R_oeis_a055183_R1
import Mathlib

open OMA.S_oeis_a055183

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a055183_R1_H1_R1

def H1 : Prop := ∀ m : ℕ, 0 < m → m ≤ 184 → m = 1 → ∃ n : ℕ, m ∈ stage n
def H2 : Prop := ∀ m : ℕ, 0 < m → m ≤ 184 → m ≠ 1 → ∃ n : ℕ, m ∈ stage n
theorem main : H1 → H2 → OMA.R_oeis_a055183_R1.H1 := by
  intro hA hB m
  intro h1
  intro h2
  by_cases h : m = 1
  · exact hA m h1 h2 h
  · exact hB m h1 h2 h
end OMA.R_oeis_a055183_R1_H1_R1
