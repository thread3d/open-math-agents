import OMAReductions.R_oeis_a079853_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a079853_R1_H1_R1

def H1 : Prop := ∀ p : ℕ, Nat.Prime p → 2 < p → p = 3 → (∑ k ∈ Finset.Icc 1 (p - 1), ((k : ZMod (p ^ 2)) ^ (p - 1))⁻¹ = (-1 : ZMod (p ^ 2)) ↔ Nat.factorial (p - 2) ≡ 1 [MOD p ^ 2])
def H2 : Prop := ∀ p : ℕ, Nat.Prime p → 2 < p → p ≠ 3 → (∑ k ∈ Finset.Icc 1 (p - 1), ((k : ZMod (p ^ 2)) ^ (p - 1))⁻¹ = (-1 : ZMod (p ^ 2)) ↔ Nat.factorial (p - 2) ≡ 1 [MOD p ^ 2])
theorem main : H1 → H2 → OMA.R_oeis_a079853_R1.H1 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 3
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_oeis_a079853_R1_H1_R1
