import OMAReductions.R_oeis_a364131_R2
import Mathlib

open OMA.S_oeis_a364131 ArithmeticFunction

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a364131_R2_H1_R1

def H1 : Prop := ∀ s : ℕ, Odd s → 1 < s → ¬ s.Prime → s = 3 → ¬ sigma 1 (s^2) ∣ ((s.factorization.prod (fun t d => (Nat.nth Nat.Prime (Nat.primeCounting' t+1))^d)))^2
def H2 : Prop := ∀ s : ℕ, Odd s → 1 < s → ¬ s.Prime → s ≠ 3 → ¬ sigma 1 (s^2) ∣ ((s.factorization.prod (fun t d => (Nat.nth Nat.Prime (Nat.primeCounting' t+1))^d)))^2
theorem main : H1 → H2 → OMA.R_oeis_a364131_R2.H1 := by
  intro hA hB s
  intro h1
  intro h2
  intro h3
  by_cases h : s = 3
  · exact hA s h1 h2 h3 h
  · exact hB s h1 h2 h3 h
end OMA.R_oeis_a364131_R2_H1_R1
