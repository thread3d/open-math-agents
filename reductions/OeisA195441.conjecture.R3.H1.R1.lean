import OMAReductions.R_OeisA195441_conjecture_R3
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA195441_conjecture_R3_H1_R1

def H1 : Prop := ∀ n : ℕ, 1 ≤ n → n = 1 → OeisA195441.a (n - 1) = ∏ p ∈ (Nat.primesLE n).filter (fun p => p ≤ (p.digits n).sum), p
def H2 : Prop := ∀ n : ℕ, 1 ≤ n → n ≠ 1 → OeisA195441.a (n - 1) = ∏ p ∈ (Nat.primesLE n).filter (fun p => p ≤ (p.digits n).sum), p
theorem main : H1 → H2 → OMA.R_OeisA195441_conjecture_R3.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_OeisA195441_conjecture_R3_H1_R1
