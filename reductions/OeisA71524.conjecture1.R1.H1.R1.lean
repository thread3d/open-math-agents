import OMAReductions.R_OeisA71524_conjecture1_R1
import Mathlib

open Matrix

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA71524_conjecture1_R1_H1_R1

def H1 : Prop := ∀ m : ℕ, 201 ≤ m → m = 201 → Matrix.det (fun (i j : Fin m) => if ((2*i.val+1)^2 + (2*j.val+2)^2).Prime then (1:ℤ) else 0) ≠ 0
def H2 : Prop := ∀ m : ℕ, 201 ≤ m → m ≠ 201 → Matrix.det (fun (i j : Fin m) => if ((2*i.val+1)^2 + (2*j.val+2)^2).Prime then (1:ℤ) else 0) ≠ 0
theorem main : H1 → H2 → OMA.R_OeisA71524_conjecture1_R1.H1 := by
  intro hA hB m
  intro h1
  by_cases h : m = 201
  · exact hA m h1 h
  · exact hB m h1 h
end OMA.R_OeisA71524_conjecture1_R1_H1_R1
