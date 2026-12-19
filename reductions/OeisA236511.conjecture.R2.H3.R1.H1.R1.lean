import OMAReductions.R_OeisA236511_conjecture_R2_H3_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA236511_conjecture_R2_H3_R1_H1_R1

def H1 : Prop := ∀ t : ℕ, 17 ≤ t → t = 17 → 2^(t+1) ≤ ∏ p ∈ (Finset.range (10*t+2)).filter (fun p => p.Prime ∧ p%30 = 1), p
def H2 : Prop := ∀ t : ℕ, 17 ≤ t → t ≠ 17 → 2^(t+1) ≤ ∏ p ∈ (Finset.range (10*t+2)).filter (fun p => p.Prime ∧ p%30 = 1), p
theorem main : H1 → H2 → OMA.R_OeisA236511_conjecture_R2_H3_R1.H1 := by
  intro hA hB t
  intro h1
  by_cases h : t = 17
  · exact hA t h1 h
  · exact hB t h1 h
end OMA.R_OeisA236511_conjecture_R2_H3_R1_H1_R1
