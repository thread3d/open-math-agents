import OMAReductions.R_OeisA247824_conjecture_2_R2_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA247824_conjecture_2_R2_H2_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 16 ≤ k → k ≤ 19 → k = 16 → (match k with | 16 => 1868322 | 17 => 5439831 | 18 => 13035617 | 19 => 30841311 | 20 => 74817963 | 21 => 186410820 | 22 => 473516362 | 23 => 1217243845 | 24 => 3150831586 | 25 => 8190661628 | 26 => 21351698632 | 27 => 55776385171 | 28 => 145951135231 | 29 => 382482495192 | 30 => 1003670521498 | _ => 1748116320732) ≤ ((fun a : ℕ => max a (min 1748116320732 (Nat.primeCounting' (k*(a+1322164)-20868473)+1)))^[850]) 1
def H2 : Prop := ∀ k : ℕ, 16 ≤ k → k ≤ 19 → k ≠ 16 → (match k with | 16 => 1868322 | 17 => 5439831 | 18 => 13035617 | 19 => 30841311 | 20 => 74817963 | 21 => 186410820 | 22 => 473516362 | 23 => 1217243845 | 24 => 3150831586 | 25 => 8190661628 | 26 => 21351698632 | 27 => 55776385171 | 28 => 145951135231 | 29 => 382482495192 | 30 => 1003670521498 | _ => 1748116320732) ≤ ((fun a : ℕ => max a (min 1748116320732 (Nat.primeCounting' (k*(a+1322164)-20868473)+1)))^[850]) 1
theorem main : H1 → H2 → OMA.R_OeisA247824_conjecture_2_R2_H2_R1.H1 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 16
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_OeisA247824_conjecture_2_R2_H2_R1_H1_R1
