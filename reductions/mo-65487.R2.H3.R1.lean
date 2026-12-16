import OMAReductions.R_mo_65487_R2
import Mathlib

open ArithmeticFunction

/-! Split at the least admissible value. -/

namespace OMA.R_mo_65487_R2_H3_R1

def H1 : Prop := ∀ s : ℕ, Odd s → 3 ≤ s.primeFactors.card → s = 2 → 2 * sigma 1 (s ^ 2) ≠ 3 * (s ^ 2 + 1)
def H2 : Prop := ∀ s : ℕ, Odd s → 3 ≤ s.primeFactors.card → s ≠ 2 → 2 * sigma 1 (s ^ 2) ≠ 3 * (s ^ 2 + 1)
theorem main : H1 → H2 → OMA.R_mo_65487_R2.H3 := by
  intro hA hB s
  intro h1
  intro h2
  by_cases h : s = 2
  · exact hA s h1 h2 h
  · exact hB s h1 h2 h
end OMA.R_mo_65487_R2_H3_R1
