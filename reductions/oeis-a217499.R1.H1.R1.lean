import OMAReductions.R_oeis_a217499_R1
import Mathlib

open OMA.S_oeis_a217499

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a217499_R1_H1_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 7 ≤ p → (2 ^ p - 1).Prime → p = 7 → Nat.iterate (fun x : ZMod (2 ^ p - 1) => x ^ 2 - 2) (p - 2) (((2 ^ p + 1) / 3 : ℕ) : ZMod (2 ^ p - 1)) = 0
def H2 : Prop := ∀ p : ℕ, p.Prime → 7 ≤ p → (2 ^ p - 1).Prime → p ≠ 7 → Nat.iterate (fun x : ZMod (2 ^ p - 1) => x ^ 2 - 2) (p - 2) (((2 ^ p + 1) / 3 : ℕ) : ZMod (2 ^ p - 1)) = 0
theorem main : H1 → H2 → OMA.R_oeis_a217499_R1.H1 := by
  intro hA hB p
  intro h1
  intro h2
  intro h3
  by_cases h : p = 7
  · exact hA p h1 h2 h3 h
  · exact hB p h1 h2 h3 h
end OMA.R_oeis_a217499_R1_H1_R1
