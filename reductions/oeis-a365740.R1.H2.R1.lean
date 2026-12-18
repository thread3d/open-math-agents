import OMAReductions.R_oeis_a365740_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a365740_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 31957 ≤ n → n = 31957 → Nat.primeCounting n + 64 ≤ OMA.S_oeis_a365740.b n
def H2 : Prop := ∀ n : ℕ, 31957 ≤ n → n ≠ 31957 → Nat.primeCounting n + 64 ≤ OMA.S_oeis_a365740.b n
theorem main : H1 → H2 → OMA.R_oeis_a365740_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 31957
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a365740_R1_H2_R1
