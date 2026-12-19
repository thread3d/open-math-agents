import OMAReductions.R_oeis_a282985_R1
import Mathlib

open OMA.S_oeis_a282985

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a282985_R1_H3_R1

def H1 : Prop := ∀ t : ℕ, 30 ≤ t → t % 2 = 0 → t = 30 → (OMA.S_oeis_a282985.cell 541 t 11 3 = true ∨ OMA.S_oeis_a282985.cell 541 t 12 4 = true)
def H2 : Prop := ∀ t : ℕ, 30 ≤ t → t % 2 = 0 → t ≠ 30 → (OMA.S_oeis_a282985.cell 541 t 11 3 = true ∨ OMA.S_oeis_a282985.cell 541 t 12 4 = true)
theorem main : H1 → H2 → OMA.R_oeis_a282985_R1.H3 := by
  intro hA hB t
  intro h1
  intro h2
  by_cases h : t = 30
  · exact hA t h1 h2 h
  · exact hB t h1 h2 h
end OMA.R_oeis_a282985_R1_H3_R1
