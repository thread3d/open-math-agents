import OMAReductions.R_CunninghamChain_infinitely_many_firstKind_chains_R1_H2_R2
import Mathlib

open CunninghamChain

/-! Split at the least admissible value. -/

namespace OMA.R_CunninghamChain_infinitely_many_firstKind_chains_R1_H2_R2_H2_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 2 < p → p = 3 → ∃ j : ℕ, 0 < j ∧ (2 : ℕ) ^ j ≡ 1 [MOD p]
def H2 : Prop := ∀ p : ℕ, p.Prime → 2 < p → p ≠ 3 → ∃ j : ℕ, 0 < j ∧ (2 : ℕ) ^ j ≡ 1 [MOD p]
theorem main : H1 → H2 → OMA.R_CunninghamChain_infinitely_many_firstKind_chains_R1_H2_R2.H2 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 3
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_CunninghamChain_infinitely_many_firstKind_chains_R1_H2_R2_H2_R1
