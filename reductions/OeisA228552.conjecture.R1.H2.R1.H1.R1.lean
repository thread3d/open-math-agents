import OMAReductions.R_OeisA228552_conjecture_R1_H2_R1
import Mathlib

open Matrix

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA228552_conjecture_R1_H2_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 200 < k → k = 201 → Matrix.det (fun i j : Fin k => if Nat.Prime (2 * (i.val + j.val) + 3) then (1 : ℤ) else 0) ≠ 0
def H2 : Prop := ∀ k : ℕ, 200 < k → k ≠ 201 → Matrix.det (fun i j : Fin k => if Nat.Prime (2 * (i.val + j.val) + 3) then (1 : ℤ) else 0) ≠ 0
theorem main : H1 → H2 → OMA.R_OeisA228552_conjecture_R1_H2_R1.H1 := by
  intro hA hB k
  intro h1
  by_cases h : k = 201
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_OeisA228552_conjecture_R1_H2_R1_H1_R1
