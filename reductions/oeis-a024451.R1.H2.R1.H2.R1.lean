import OMAReductions.R_oeis_a024451_R1_H2_R1
import Mathlib

open OMA.S_oeis_a024451 (a)

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a024451_R1_H2_R1_H2_R1

def H1 : Prop := ∀ r : ℕ, r.Prime → 10000 < r → r ≤ 100000 → r ∣ a (Nat.count Nat.Prime r) → r = 10001 → ¬ r ∣ a (Nat.count Nat.Prime r) / r
def H2 : Prop := ∀ r : ℕ, r.Prime → 10000 < r → r ≤ 100000 → r ∣ a (Nat.count Nat.Prime r) → r ≠ 10001 → ¬ r ∣ a (Nat.count Nat.Prime r) / r
theorem main : H1 → H2 → OMA.R_oeis_a024451_R1_H2_R1.H2 := by
  intro hA hB r
  intro h1
  intro h2
  intro h3
  intro h4
  by_cases h : r = 10001
  · exact hA r h1 h2 h3 h4 h
  · exact hB r h1 h2 h3 h4 h
end OMA.R_oeis_a024451_R1_H2_R1_H2_R1
