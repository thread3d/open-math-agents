import OMAReductions.R_oeis_a350523_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a350523_R1_H2_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 50000 < p → p = 50021 → ¬ p ∣ OMA.S_oeis_a350523.leftFactorial p
def H2 : Prop := ∀ p : ℕ, p.Prime → 50000 < p → p ≠ 50021 → ¬ p ∣ OMA.S_oeis_a350523.leftFactorial p
theorem main : H1 → H2 → OMA.R_oeis_a350523_R1.H2 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 50021
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_oeis_a350523_R1_H2_R1
