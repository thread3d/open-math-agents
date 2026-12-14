import OMAReductions.R_LatinSquare_numTransversalsZn_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_LatinSquare_numTransversalsZn_R2_H2_R1

def H1 : Prop := ∀ k : ℕ, 1 ≤ k → k = 1 → (LatinSquare.z (2*k+1) : ℝ) ≤ (3/4 : ℝ)^k * (2*k+1).factorial
def H2 : Prop := ∀ k : ℕ, 1 ≤ k → k ≠ 1 → (LatinSquare.z (2*k+1) : ℝ) ≤ (3/4 : ℝ)^k * (2*k+1).factorial
theorem main : H1 → H2 → OMA.R_LatinSquare_numTransversalsZn_R2.H2 := by
  intro hA hB k
  intro h1
  by_cases h : k = 1
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_LatinSquare_numTransversalsZn_R2_H2_R1
