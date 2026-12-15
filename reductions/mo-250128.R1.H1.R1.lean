import OMAReductions.R_mo_250128_R1
import Mathlib

open scoped BigOperators

/-! Split at the least admissible value. -/

namespace OMA.R_mo_250128_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 1 ≤ n → n = 1 → (∏ k ∈ Finset.range n, (⟨1, (k : ℤ) + 1⟩ : GaussianInt)).re ≠ 0
def H2 : Prop := ∀ n : ℕ, 1 ≤ n → n ≠ 1 → (∏ k ∈ Finset.range n, (⟨1, (k : ℤ) + 1⟩ : GaussianInt)).re ≠ 0
theorem main : H1 → H2 → OMA.R_mo_250128_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_mo_250128_R1_H1_R1
