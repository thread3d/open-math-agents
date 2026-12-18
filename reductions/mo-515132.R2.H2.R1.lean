import OMAReductions.R_mo_515132_R2
import Mathlib

open OMA.S_mo_515132 (axisPrimeSum diagonalPrimeProduct)
open OMA.S_mo_515132 (axisEntries diagonalEntries)

/-! Split at the least admissible value. -/

namespace OMA.R_mo_515132_R2_H2_R1

def H1 : Prop := ∀ n : ℕ, 31 ≤ n → n = 31 → ¬ (axisPrimeSum n ∣ diagonalPrimeProduct n)
def H2 : Prop := ∀ n : ℕ, 31 ≤ n → n ≠ 31 → ¬ (axisPrimeSum n ∣ diagonalPrimeProduct n)
theorem main : H1 → H2 → OMA.R_mo_515132_R2.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 31
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_mo_515132_R2_H2_R1
