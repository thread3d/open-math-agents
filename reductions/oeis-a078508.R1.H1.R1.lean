import OMAReductions.R_oeis_a078508_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a078508_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 2000 < n → n = 2001 → (OMA.S_oeis_a078508.primesBetween n).Nonempty
def H2 : Prop := ∀ n : ℕ, 2000 < n → n ≠ 2001 → (OMA.S_oeis_a078508.primesBetween n).Nonempty
theorem main : H1 → H2 → OMA.R_oeis_a078508_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 2001
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a078508_R1_H1_R1
