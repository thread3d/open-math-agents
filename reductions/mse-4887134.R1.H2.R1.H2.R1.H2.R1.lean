import OMAReductions.R_mse_4887134_R1_H2_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_mse_4887134_R1_H2_R1_H2_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, 6≤k → k%2=0 → k%18≠14 → k%36≠28 → 2^(3*2^((k-2)/3)) ≡ 1 [MOD 3*2^k+1] → k = 6 → (3*2^k+1).Prime
def H2 : Prop := ∀ k : ℕ, 6≤k → k%2=0 → k%18≠14 → k%36≠28 → 2^(3*2^((k-2)/3)) ≡ 1 [MOD 3*2^k+1] → k ≠ 6 → (3*2^k+1).Prime
theorem main : H1 → H2 → OMA.R_mse_4887134_R1_H2_R1_H2_R1.H2 := by
  intro hA hB k
  intro h1
  intro h2
  intro h3
  intro h4
  intro h5
  by_cases h : k = 6
  · exact hA k h1 h2 h3 h4 h5 h
  · exact hB k h1 h2 h3 h4 h5 h
end OMA.R_mse_4887134_R1_H2_R1_H2_R1_H2_R1
