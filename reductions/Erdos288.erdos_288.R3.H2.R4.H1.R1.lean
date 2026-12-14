import OMAReductions.R_Erdos288_erdos_288_R3_H2_R4
import Mathlib

open scoped BigOperators

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos288_erdos_288_R3_H2_R4_H1_R1

def H1 : Prop := ∀ x : ℕ, 25 ≤ x → x = 25 → ∃ q : ℕ, q.Prime ∧ x < q ∧ 5 * q ≤ 6 * x
def H2 : Prop := ∀ x : ℕ, 25 ≤ x → x ≠ 25 → ∃ q : ℕ, q.Prime ∧ x < q ∧ 5 * q ≤ 6 * x
theorem main : H1 → H2 → OMA.R_Erdos288_erdos_288_R3_H2_R4.H1 := by
  intro hA hB x
  intro h1
  by_cases h : x = 25
  · exact hA x h1 h
  · exact hB x h1 h
end OMA.R_Erdos288_erdos_288_R3_H2_R4_H1_R1
