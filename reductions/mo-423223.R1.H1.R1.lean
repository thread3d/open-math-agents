import OMAReductions.R_mo_423223_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_mo_423223_R1_H1_R1

def H1 : Prop := ∀ m : ℕ, 3 ≤ m → m = 3 → 2 ∈ OMA.S_mo_423223.colourCounts m
def H2 : Prop := ∀ m : ℕ, 3 ≤ m → m ≠ 3 → 2 ∈ OMA.S_mo_423223.colourCounts m
theorem main : H1 → H2 → OMA.R_mo_423223_R1.H1 := by
  intro hA hB m
  intro h1
  by_cases h : m = 3
  · exact hA m h1 h
  · exact hB m h1 h
end OMA.R_mo_423223_R1_H1_R1
