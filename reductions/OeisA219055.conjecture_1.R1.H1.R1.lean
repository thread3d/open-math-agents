import OMAReductions.R_OeisA219055_conjecture_1_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA219055_conjecture_1_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, ((Even n ∧ 8012 < n) ∨ (Odd n ∧ 15727 < n)) → n ≤ 100000000 → n = 0 → 0 < OeisA219055.a n
def H2 : Prop := ∀ n : ℕ, ((Even n ∧ 8012 < n) ∨ (Odd n ∧ 15727 < n)) → n ≤ 100000000 → n ≠ 0 → 0 < OeisA219055.a n
theorem main : H1 → H2 → OMA.R_OeisA219055_conjecture_1_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 0
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_OeisA219055_conjecture_1_R1_H1_R1
