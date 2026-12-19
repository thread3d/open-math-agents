import OMAReductions.R_OeisA247824_conjecture_2_R2_H3_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA247824_conjecture_2_R2_H3_R1_H2_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 19 ≤ k → k ≤ 20 → k = 19 → ((fun b : ℕ => min b (Nat.primeCounting (k*(b+1322164)-20868473)))^[850]) 1748116320731 ≤ (match k with | 16 => 1868339 | 17 => 5440172 | 18 => 13035616 | 19 => 30841468 | 20 => 74817962 | 21 => 186410819 | 22 => 473516561 | 23 => 1217243869 | 24 => 3150831589 | 25 => 8190661754 | 26 => 21351698676 | 27 => 55776385170 | 28 => 145951135246 | 29 => 382482495585 | 30 => 1003670521551 | _ => 0)
def H2 : Prop := ∀ k : ℕ, 19 ≤ k → k ≤ 20 → k ≠ 19 → ((fun b : ℕ => min b (Nat.primeCounting (k*(b+1322164)-20868473)))^[850]) 1748116320731 ≤ (match k with | 16 => 1868339 | 17 => 5440172 | 18 => 13035616 | 19 => 30841468 | 20 => 74817962 | 21 => 186410819 | 22 => 473516561 | 23 => 1217243869 | 24 => 3150831589 | 25 => 8190661754 | 26 => 21351698676 | 27 => 55776385170 | 28 => 145951135246 | 29 => 382482495585 | 30 => 1003670521551 | _ => 0)
theorem main : H1 → H2 → OMA.R_OeisA247824_conjecture_2_R2_H3_R1_H2_R1.H1 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 19
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_OeisA247824_conjecture_2_R2_H3_R1_H2_R1_H1_R1
