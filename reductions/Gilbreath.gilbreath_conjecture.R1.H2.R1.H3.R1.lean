import OMAReductions.R_Gilbreath_gilbreath_conjecture_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_Gilbreath_gilbreath_conjecture_R1_H2_R1_H3_R1

def H1 : Prop := ∀ r : ℕ, 500 ≤ r → Gilbreath.d r 1 = 2 → r = 500 → Gilbreath.d r 2 ≤ 4
def H2 : Prop := ∀ r : ℕ, 500 ≤ r → Gilbreath.d r 1 = 2 → r ≠ 500 → Gilbreath.d r 2 ≤ 4
theorem main : H1 → H2 → OMA.R_Gilbreath_gilbreath_conjecture_R1_H2_R1.H3 := by
  intro hA hB r
  intro h1
  intro h2
  by_cases h : r = 500
  · exact hA r h1 h2 h
  · exact hB r h1 h2 h
end OMA.R_Gilbreath_gilbreath_conjecture_R1_H2_R1_H3_R1
