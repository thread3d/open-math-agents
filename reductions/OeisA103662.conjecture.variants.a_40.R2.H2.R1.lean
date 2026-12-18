import OMAReductions.R_OeisA103662_conjecture_variants_a_40_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA103662_conjecture_variants_a_40_R2_H2_R1

def H1 : Prop := ∀ b : ℕ, 1 < b → b % 2 = 0 → ¬ 5 ∣ b → b = 2 → 0 ∈ Nat.digits 10 (b ^ 40)
def H2 : Prop := ∀ b : ℕ, 1 < b → b % 2 = 0 → ¬ 5 ∣ b → b ≠ 2 → 0 ∈ Nat.digits 10 (b ^ 40)
theorem main : H1 → H2 → OMA.R_OeisA103662_conjecture_variants_a_40_R2.H2 := by
  intro hA hB b
  intro h1
  intro h2
  intro h3
  by_cases h : b = 2
  · exact hA b h1 h2 h3 h
  · exact hB b h1 h2 h3 h
end OMA.R_OeisA103662_conjecture_variants_a_40_R2_H2_R1
