import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H2_R1_H1_R1_H1_R1_H2_R1_H1_R1_H2_R2_H3_R2_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H2_R1_H1_R1_H1_R1_H2_R1_H1_R1_H2_R2_H3_R2_H2_R1_H1_R1

def H1 : Prop := ∀ z : ℕ, z.Prime → 41249≤z → z≤63472 → z%3=1 → (2*z-1).Prime → z = 1 → ¬ z+1 ∣ 2^16*3*5*7*19*31*223*607*3967*8191*19423
def H2 : Prop := ∀ z : ℕ, z.Prime → 41249≤z → z≤63472 → z%3=1 → (2*z-1).Prime → z ≠ 1 → ¬ z+1 ∣ 2^16*3*5*7*19*31*223*607*3967*8191*19423
theorem main : H1 → H2 → OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H2_R1_H1_R1_H1_R1_H2_R1_H1_R1_H2_R2_H3_R2_H2_R1.H1 := by
  intro hA hB z
  intro h1
  intro h2
  intro h3
  intro h4
  intro h5
  by_cases h : z = 1
  · exact hA z h1 h2 h3 h4 h5 h
  · exact hB z h1 h2 h3 h4 h5 h
end OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H2_R1_H1_R1_H1_R1_H2_R1_H1_R1_H2_R2_H3_R2_H2_R1_H1_R1
