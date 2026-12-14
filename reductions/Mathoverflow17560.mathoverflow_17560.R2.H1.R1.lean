import OMAReductions.R_Mathoverflow17560_mathoverflow_17560_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_Mathoverflow17560_mathoverflow_17560_R2_H1_R1

def H1 : Prop := ∀ m : ℕ, 1 < m → ¬ 2 ∣ m → m = 2 → ∀ n : ℕ, (3 : ℝ) ^ (Real.log m / Real.log 2) ≠ n
def H2 : Prop := ∀ m : ℕ, 1 < m → ¬ 2 ∣ m → m ≠ 2 → ∀ n : ℕ, (3 : ℝ) ^ (Real.log m / Real.log 2) ≠ n
theorem main : H1 → H2 → OMA.R_Mathoverflow17560_mathoverflow_17560_R2.H1 := by
  intro hA hB m
  intro h1
  intro h2
  by_cases h : m = 2
  · exact hA m h1 h2 h
  · exact hB m h1 h2 h
end OMA.R_Mathoverflow17560_mathoverflow_17560_R2_H1_R1
