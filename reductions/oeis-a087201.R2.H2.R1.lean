import OMAReductions.R_oeis_a087201_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a087201_R2_H2_R1

def H1 : Prop := ∀ n : ℕ, 3 ≤ n → n = 3 → 1 < OMA.S_oeis_a087201.a n ∧ OMA.S_oeis_a087201.firstM n < OMA.S_oeis_a087201.a n ∧ OMA.S_oeis_a087201.a n < OMA.S_oeis_a087201.primorial n ∧ (OMA.S_oeis_a087201.primorial n - OMA.S_oeis_a087201.a n).Prime ∧ Nat.nth Nat.Prime (n - 1) < OMA.S_oeis_a087201.primorial n - OMA.S_oeis_a087201.a n
def H2 : Prop := ∀ n : ℕ, 3 ≤ n → n ≠ 3 → 1 < OMA.S_oeis_a087201.a n ∧ OMA.S_oeis_a087201.firstM n < OMA.S_oeis_a087201.a n ∧ OMA.S_oeis_a087201.a n < OMA.S_oeis_a087201.primorial n ∧ (OMA.S_oeis_a087201.primorial n - OMA.S_oeis_a087201.a n).Prime ∧ Nat.nth Nat.Prime (n - 1) < OMA.S_oeis_a087201.primorial n - OMA.S_oeis_a087201.a n
theorem main : H1 → H2 → OMA.R_oeis_a087201_R2.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 3
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a087201_R2_H2_R1
