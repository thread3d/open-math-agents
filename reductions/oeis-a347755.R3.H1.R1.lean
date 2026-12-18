import OMAReductions.R_oeis_a347755_R3
import Mathlib

open OMA.S_oeis_a347755

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a347755_R3_H1_R1

def H1 : Prop := ∀ c : ℕ, 8 ≤ c → ¬ c.Prime → c = 8 → c ∈ OMA.S_oeis_a347755.terms (3 * c / 2 + 1)
def H2 : Prop := ∀ c : ℕ, 8 ≤ c → ¬ c.Prime → c ≠ 8 → c ∈ OMA.S_oeis_a347755.terms (3 * c / 2 + 1)
theorem main : H1 → H2 → OMA.R_oeis_a347755_R3.H1 := by
  intro hA hB c
  intro h1
  intro h2
  by_cases h : c = 8
  · exact hA c h1 h2 h
  · exact hB c h1 h2 h
end OMA.R_oeis_a347755_R3_H1_R1
