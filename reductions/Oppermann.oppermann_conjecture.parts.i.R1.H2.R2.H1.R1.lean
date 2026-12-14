import OMAReductions.R_Oppermann_oppermann_conjecture_parts_i_R1_H2_R2
import Mathlib

open Finset

/-! Split at the least admissible value. -/

namespace OMA.R_Oppermann_oppermann_conjecture_parts_i_R1_H2_R2_H1_R1

def H1 : Prop := ∀ x : ℕ, 1000 < x → x ≤ 2^46 → x = 1001 → ∃ p ∈ Ioo (x*(x-1)) (x^2), p.Prime
def H2 : Prop := ∀ x : ℕ, 1000 < x → x ≤ 2^46 → x ≠ 1001 → ∃ p ∈ Ioo (x*(x-1)) (x^2), p.Prime
theorem main : H1 → H2 → OMA.R_Oppermann_oppermann_conjecture_parts_i_R1_H2_R2.H1 := by
  intro hA hB x
  intro h1
  intro h2
  by_cases h : x = 1001
  · exact hA x h1 h2 h
  · exact hB x h1 h2 h
end OMA.R_Oppermann_oppermann_conjecture_parts_i_R1_H2_R2_H1_R1
