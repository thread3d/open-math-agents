import OMAReductions.R_OeisA251758_conjecture_R1
import Mathlib

open OeisA251758

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA251758_conjecture_R1_H2_R1

def H1 : Prop := ∀ x : ℕ, 2 ≤ x → a x = 8 → x = 2 → Nat.kthPrimorial 12 / Nat.kthPrimorial (Nat.primeCounting' 8) ≤ x
def H2 : Prop := ∀ x : ℕ, 2 ≤ x → a x = 8 → x ≠ 2 → Nat.kthPrimorial 12 / Nat.kthPrimorial (Nat.primeCounting' 8) ≤ x
theorem main : H1 → H2 → OMA.R_OeisA251758_conjecture_R1.H2 := by
  intro hA hB x
  intro h1
  intro h2
  by_cases h : x = 2
  · exact hA x h1 h2 h
  · exact hB x h1 h2 h
end OMA.R_OeisA251758_conjecture_R1_H2_R1
