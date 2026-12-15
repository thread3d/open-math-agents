import OMAReductions.R_AndrewsCurtis_andrews_curtis_conjecture_R2_H2_R1
import Mathlib

open AndrewsCurtis Relation Function

/-! Split at the least admissible value. -/

namespace OMA.R_AndrewsCurtis_andrews_curtis_conjecture_R2_H2_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 3 ≤ n → n = 3 → ∀ e : FreeGroup (Fin n) ≃* FreeGroup (Fin n), Equivalent (fun i => e (FreeGroup.of i)) (standardRelators n)
def H2 : Prop := ∀ n : ℕ, 3 ≤ n → n ≠ 3 → ∀ e : FreeGroup (Fin n) ≃* FreeGroup (Fin n), Equivalent (fun i => e (FreeGroup.of i)) (standardRelators n)
theorem main : H1 → H2 → OMA.R_AndrewsCurtis_andrews_curtis_conjecture_R2_H2_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 3
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_AndrewsCurtis_andrews_curtis_conjecture_R2_H2_R1_H1_R1
