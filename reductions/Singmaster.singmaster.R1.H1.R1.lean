import OMAReductions.R_Singmaster_singmaster_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_Singmaster_singmaster_R1_H1_R1

def H1 : Prop := ∀ t : ℕ, 1 < t → t = 2 → (Singmaster.solutions t).Finite
def H2 : Prop := ∀ t : ℕ, 1 < t → t ≠ 2 → (Singmaster.solutions t).Finite
theorem main : H1 → H2 → OMA.R_Singmaster_singmaster_R1.H1 := by
  intro hA hB t
  intro h1
  by_cases h : t = 2
  · exact hA t h1 h
  · exact hB t h1 h
end OMA.R_Singmaster_singmaster_R1_H1_R1
