import OMAReductions.R_oeis_a275815_R1
import Mathlib

open OMA.S_oeis_a275815

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a275815_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 6 ≤ n → n = 6 → (8*(n-2)^2) ∈ {m : ℕ | ∃ s : Finset (Square n), moves s = m}
def H2 : Prop := ∀ n : ℕ, 6 ≤ n → n ≠ 6 → (8*(n-2)^2) ∈ {m : ℕ | ∃ s : Finset (Square n), moves s = m}
theorem main : H1 → H2 → OMA.R_oeis_a275815_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 6
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a275815_R1_H1_R1
