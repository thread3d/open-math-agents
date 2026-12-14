import OMAReductions.R_ScholzConjecture_scholz_conjecture_R3
import Mathlib

open ScholzConjecture

/-! Split at the least admissible value. -/

namespace OMA.R_ScholzConjecture_scholz_conjecture_R3_H1_R1

def H1 : Prop := ∀ n : ℕ, 0 < n → n = 1 → additionChainLength (2 ^ n - 1) ≤ n - 1 + Nat.log 2 n + (n.bits.count true - 1)
def H2 : Prop := ∀ n : ℕ, 0 < n → n ≠ 1 → additionChainLength (2 ^ n - 1) ≤ n - 1 + Nat.log 2 n + (n.bits.count true - 1)
theorem main : H1 → H2 → OMA.R_ScholzConjecture_scholz_conjecture_R3.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_ScholzConjecture_scholz_conjecture_R3_H1_R1
