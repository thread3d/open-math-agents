import OMAReductions.R_oeis_a279027_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a279027_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 40000 < n → n = 40001 → 0 < OMA.S_oeis_a279027.primeCount n
def H2 : Prop := ∀ n : ℕ, 40000 < n → n ≠ 40001 → 0 < OMA.S_oeis_a279027.primeCount n
theorem main : H1 → H2 → OMA.R_oeis_a279027_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 40001
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a279027_R1_H2_R1
