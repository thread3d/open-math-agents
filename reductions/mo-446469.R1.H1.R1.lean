import OMAReductions.R_mo_446469_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_mo_446469_R1_H1_R1

def H1 : Prop := ∀ a : ℕ, 300 ≤ a → a < 65836 → a = 300 → ∃ x y z t : ℕ, 2*a+1 = x^2+y^2+z^4+t^4
def H2 : Prop := ∀ a : ℕ, 300 ≤ a → a < 65836 → a ≠ 300 → ∃ x y z t : ℕ, 2*a+1 = x^2+y^2+z^4+t^4
theorem main : H1 → H2 → OMA.R_mo_446469_R1.H1 := by
  intro hA hB a
  intro h1
  intro h2
  by_cases h : a = 300
  · exact hA a h1 h2 h
  · exact hB a h1 h2 h
end OMA.R_mo_446469_R1_H1_R1
