import OMAReductions.R_mo_426102_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_mo_426102_R1_H1_R1

def H1 : Prop := ∀ r : ℕ, 0 < r → r ≤ 4 → r = 1 → ∃ p : ℝ × ℝ, Relation.ReflTransGen (fun x y : ℝ × ℝ => y = OMA.S_mo_426102.aProcess x ∨ y = OMA.S_mo_426102.bProcess x) (0, 1) p ∧ p.1 ≠ 0 ∧ p.2 / p.1 = (r : ℝ)
def H2 : Prop := ∀ r : ℕ, 0 < r → r ≤ 4 → r ≠ 1 → ∃ p : ℝ × ℝ, Relation.ReflTransGen (fun x y : ℝ × ℝ => y = OMA.S_mo_426102.aProcess x ∨ y = OMA.S_mo_426102.bProcess x) (0, 1) p ∧ p.1 ≠ 0 ∧ p.2 / p.1 = (r : ℝ)
theorem main : H1 → H2 → OMA.R_mo_426102_R1.H1 := by
  intro hA hB r
  intro h1
  intro h2
  by_cases h : r = 1
  · exact hA r h1 h2 h
  · exact hB r h1 h2 h
end OMA.R_mo_426102_R1_H1_R1
