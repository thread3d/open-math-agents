import OMAReductions.R_mo_304251_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_mo_304251_R2_H1_R1

def H1 : Prop := ∀ m : ℕ, 2 ≤ m → m = 2 → (OMA.S_mo_304251.racahSum 2 m = 0 ↔ m = 3)
def H2 : Prop := ∀ m : ℕ, 2 ≤ m → m ≠ 2 → (OMA.S_mo_304251.racahSum 2 m = 0 ↔ m = 3)
theorem main : H1 → H2 → OMA.R_mo_304251_R2.H1 := by
  intro hA hB m
  intro h1
  by_cases h : m = 2
  · exact hA m h1 h
  · exact hB m h1 h
end OMA.R_mo_304251_R2_H1_R1
