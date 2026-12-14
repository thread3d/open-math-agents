import OMAReductions.R_Fermat_fermat_number_are_composite_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_Fermat_fermat_number_are_composite_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 4 < n → n ≤ 19 → n = 5 → ¬ Prime n.fermatNumber
def H2 : Prop := ∀ n : ℕ, 4 < n → n ≤ 19 → n ≠ 5 → ¬ Prime n.fermatNumber
theorem main : H1 → H2 → OMA.R_Fermat_fermat_number_are_composite_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 5
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_Fermat_fermat_number_are_composite_R1_H1_R1
