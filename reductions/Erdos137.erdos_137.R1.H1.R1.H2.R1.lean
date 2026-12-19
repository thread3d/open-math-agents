import OMAReductions.R_Erdos137_erdos_137_R1_H1_R1
import Mathlib

open Finset

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos137_erdos_137_R1_H1_R1_H2_R1

def H1 : Prop := ∀ a : ℕ, 0 < a → a = 1 → ((a*(a+1)*(a+2)).Powerful ↔ (a.Powerful ∧ (a+1).Powerful ∧ (a+2).Powerful) ∨ (4 ∣ a ∧ a.Powerful ∧ (a+1).Powerful ∧ ((a+2)/2).Powerful) ∨ (4 ∣ a+2 ∧ (a/2).Powerful ∧ (a+1).Powerful ∧ (a+2).Powerful))
def H2 : Prop := ∀ a : ℕ, 0 < a → a ≠ 1 → ((a*(a+1)*(a+2)).Powerful ↔ (a.Powerful ∧ (a+1).Powerful ∧ (a+2).Powerful) ∨ (4 ∣ a ∧ a.Powerful ∧ (a+1).Powerful ∧ ((a+2)/2).Powerful) ∨ (4 ∣ a+2 ∧ (a/2).Powerful ∧ (a+1).Powerful ∧ (a+2).Powerful))
theorem main : H1 → H2 → OMA.R_Erdos137_erdos_137_R1_H1_R1.H2 := by
  intro hA hB a
  intro h1
  by_cases h : a = 1
  · exact hA a h1 h
  · exact hB a h1 h
end OMA.R_Erdos137_erdos_137_R1_H1_R1_H2_R1
