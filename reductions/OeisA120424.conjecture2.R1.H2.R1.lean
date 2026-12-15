import OMAReductions.R_OeisA120424_conjecture2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA120424_conjecture2_R1_H2_R1

def H1 : Prop := ∀ M : ℕ, 14 < M → M = 15 → ∃ n : ℕ, M < n ∧ (OeisA120424.a (n + 1) = OeisA120424.a n + 1 ∨ OeisA120424.a n = OeisA120424.a (n + 1) + 1)
def H2 : Prop := ∀ M : ℕ, 14 < M → M ≠ 15 → ∃ n : ℕ, M < n ∧ (OeisA120424.a (n + 1) = OeisA120424.a n + 1 ∨ OeisA120424.a n = OeisA120424.a (n + 1) + 1)
theorem main : H1 → H2 → OMA.R_OeisA120424_conjecture2_R1.H2 := by
  intro hA hB M
  intro h1
  by_cases h : M = 15
  · exact hA M h1 h
  · exact hB M h1 h
end OMA.R_OeisA120424_conjecture2_R1_H2_R1
