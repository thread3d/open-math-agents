import OMAReductions.R_oeis_a235399_R2
import Mathlib

open OMA.S_oeis_a235399

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a235399_R2_H2_R1

def H1 : Prop := ∀ block : ℕ, 11 ≤ block → block = 11 → good (9 * block + 8)
def H2 : Prop := ∀ block : ℕ, 11 ≤ block → block ≠ 11 → good (9 * block + 8)
theorem main : H1 → H2 → OMA.R_oeis_a235399_R2.H2 := by
  intro hA hB block
  intro h1
  by_cases h : block = 11
  · exact hA block h1 h
  · exact hB block h1 h
end OMA.R_oeis_a235399_R2_H2_R1
