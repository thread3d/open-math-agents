import OMAReductions.R_oeis_a372891_R1
import Mathlib

open OMA.S_oeis_a372891 AntiEliteTail

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a372891_R1_H2_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 97 ≤ p → (p % 120 = 71 ∨ p % 120 = 119) → (∀ k, (2 : ZMod p)^(2^k+1) ≠ 1) → p = 97 → ¬ (∀ i, IsSquare (Nat.fermatNumber i : ZMod p))
def H2 : Prop := ∀ p : ℕ, p.Prime → 97 ≤ p → (p % 120 = 71 ∨ p % 120 = 119) → (∀ k, (2 : ZMod p)^(2^k+1) ≠ 1) → p ≠ 97 → ¬ (∀ i, IsSquare (Nat.fermatNumber i : ZMod p))
theorem main : H1 → H2 → OMA.R_oeis_a372891_R1.H2 := by
  intro hA hB p
  intro h1
  intro h2
  intro h3
  intro h4
  by_cases h : p = 97
  · exact hA p h1 h2 h3 h4 h
  · exact hB p h1 h2 h3 h4 h
end OMA.R_oeis_a372891_R1_H2_R1
