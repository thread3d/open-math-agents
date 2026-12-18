import OMAReductions.R_mo_46444_R3
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_mo_46444_R3_H2_R1

def H1 : Prop := ∀ n : ℕ, 1 < n → ¬ n.Prime → n = 4 → ¬ OMA.S_mo_46444.HasGnu n n
def H2 : Prop := ∀ n : ℕ, 1 < n → ¬ n.Prime → n ≠ 4 → ¬ OMA.S_mo_46444.HasGnu n n
theorem main : H1 → H2 → OMA.R_mo_46444_R3.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 4
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_mo_46444_R3_H2_R1
