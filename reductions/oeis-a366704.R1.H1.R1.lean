import OMAReductions.R_oeis_a366704_R1
import Mathlib

open OMA.S_oeis_a366704 Finset

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a366704_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 20 ≤ n → n = 20 → (∀ k : ℕ, ∑ i : Fin 17, (![1, -45, 792, -7425, 42053, -154080, 380394, -648450, 773520, -648450, 380394, -154080, 42053, -7425, 792, -45, 1] : Fin 17 → ℤ) i * (a (n+3*(k+i.val)) : ℤ) = 0)
def H2 : Prop := ∀ n : ℕ, 20 ≤ n → n ≠ 20 → (∀ k : ℕ, ∑ i : Fin 17, (![1, -45, 792, -7425, 42053, -154080, 380394, -648450, 773520, -648450, 380394, -154080, 42053, -7425, 792, -45, 1] : Fin 17 → ℤ) i * (a (n+3*(k+i.val)) : ℤ) = 0)
theorem main : H1 → H2 → OMA.R_oeis_a366704_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 20
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a366704_R1_H1_R1
