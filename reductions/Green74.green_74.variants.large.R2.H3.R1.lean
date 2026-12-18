import OMAReductions.R_Green74_green_74_variants_large_R2
import Mathlib

open Filter Green74
open scoped BigOperators

/-! Split at the least admissible value. -/

namespace OMA.R_Green74_green_74_variants_large_R2_H3_R1

def H1 : Prop := ∀ d : ℕ, 102 ≤ d → d = 102 → ∀ᶠ N in atTop, N ^ (d - 100) ≤ maxNoFiveCoplanar d N
def H2 : Prop := ∀ d : ℕ, 102 ≤ d → d ≠ 102 → ∀ᶠ N in atTop, N ^ (d - 100) ≤ maxNoFiveCoplanar d N
theorem main : H1 → H2 → OMA.R_Green74_green_74_variants_large_R2.H3 := by
  intro hA hB d
  intro h1
  by_cases h : d = 102
  · exact hA d h1 h
  · exact hB d h1 h
end OMA.R_Green74_green_74_variants_large_R2_H3_R1
