import OMAReductions.R_Erdos406_erdos_406_variants_one_two_R1_H2_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_Erdos406_erdos_406_variants_one_two_R1_H2_R1_H2_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 4096 ≤ k → k < 164572 → k = 4096 → ∃ i < 64, (2^k / 3^i)%3 = 0
def H2 : Prop := ∀ k : ℕ, 4096 ≤ k → k < 164572 → k ≠ 4096 → ∃ i < 64, (2^k / 3^i)%3 = 0
theorem main : H1 → H2 → OMA.R_Erdos406_erdos_406_variants_one_two_R1_H2_R1_H2_R1.H1 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 4096
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_Erdos406_erdos_406_variants_one_two_R1_H2_R1_H2_R1_H1_R1
