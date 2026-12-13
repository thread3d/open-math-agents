import OMAReductions.R_Bugeaud01_waldschmidt_R1
import Mathlib

open Filter Bugeaud01

/-! Split at the least admissible value. -/

namespace OMA.R_Bugeaud01_waldschmidt_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 2 ≤ n → n = 2 → 0 < distToNearestInt (Real.exp n)
def H2 : Prop := ∀ n : ℕ, 2 ≤ n → n ≠ 2 → 0 < distToNearestInt (Real.exp n)
theorem main : H1 → H2 → OMA.R_Bugeaud01_waldschmidt_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 2
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_Bugeaud01_waldschmidt_R1_H2_R1
