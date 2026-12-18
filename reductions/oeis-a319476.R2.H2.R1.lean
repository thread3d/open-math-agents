import OMAReductions.R_oeis_a319476_R2
import Mathlib

open OMA.S_oeis_a319476
open OMA.S_oeis_a319476 A319476RotatedRooks

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a319476_R2_H2_R1

def H1 : Prop := ∀ n : ℕ, 0<n → n = 1 → ∀ σ : Equiv.Perm (Fin (n*n)), b (n-1)-1 ≤ (dists (n*n) σ).card
def H2 : Prop := ∀ n : ℕ, 0<n → n ≠ 1 → ∀ σ : Equiv.Perm (Fin (n*n)), b (n-1)-1 ≤ (dists (n*n) σ).card
theorem main : H1 → H2 → OMA.R_oeis_a319476_R2.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a319476_R2_H2_R1
