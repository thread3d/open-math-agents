import OMAReductions.R_OeisA130911_conjecture_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA130911_conjecture_R1_H2_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 1000000 < n → n = 1000001 → n ≤ 2 * ((Finset.Ico 4 n).filter (fun i => (Nat.digits 2 (Nat.nth Nat.Prime i)).sum % 2 = 1)).card + 4
def H2 : Prop := ∀ n : ℕ, 1000000 < n → n ≠ 1000001 → n ≤ 2 * ((Finset.Ico 4 n).filter (fun i => (Nat.digits 2 (Nat.nth Nat.Prime i)).sum % 2 = 1)).card + 4
theorem main : H1 → H2 → OMA.R_OeisA130911_conjecture_R1_H2_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1000001
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_OeisA130911_conjecture_R1_H2_R1_H2_R1
