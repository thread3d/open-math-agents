import OMAReductions.R_mse_1416221_R1_H2_R1_H1_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_mse_1416221_R1_H2_R1_H1_R1_H2_R1

def H1 : Prop := ∀ q : ℕ, q.Prime → 2 < q → 9 ^ (2 ^ (q - 1) - 1) % (2 ^ q - 1) = 1 → q = 3 → (2 ^ q - 1).Prime
def H2 : Prop := ∀ q : ℕ, q.Prime → 2 < q → 9 ^ (2 ^ (q - 1) - 1) % (2 ^ q - 1) = 1 → q ≠ 3 → (2 ^ q - 1).Prime
theorem main : H1 → H2 → OMA.R_mse_1416221_R1_H2_R1_H1_R1.H2 := by
  intro hA hB q
  intro h1
  intro h2
  intro h3
  by_cases h : q = 3
  · exact hA q h1 h2 h3 h
  · exact hB q h1 h2 h3 h
end OMA.R_mse_1416221_R1_H2_R1_H1_R1_H2_R1
