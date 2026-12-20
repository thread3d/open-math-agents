import OMAReductions.R_oeis_a066426_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a066426_R1_H3_R1

def H1 : Prop := ∀ k : ℕ, 1 ≤ k → ((k.primeFactors.erase 2).card ≤ 2 ∨ ((21 + k).primeFactors.erase 2).card ≤ 2) → k = 1 → Nat.totient (21 + k) ≠ Nat.totient 21 + Nat.totient k
def H2 : Prop := ∀ k : ℕ, 1 ≤ k → ((k.primeFactors.erase 2).card ≤ 2 ∨ ((21 + k).primeFactors.erase 2).card ≤ 2) → k ≠ 1 → Nat.totient (21 + k) ≠ Nat.totient 21 + Nat.totient k
theorem main : H1 → H2 → OMA.R_oeis_a066426_R1.H3 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 1
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_oeis_a066426_R1_H3_R1
