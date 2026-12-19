import OMAReductions.R_oeis_a002145_R2
import Mathlib

open OMA.S_oeis_a002145

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a002145_R2_H1_R1

def H1 : Prop := ∀ x : ℕ, 132 ≤ x → x = 132 → x / (8 * (x.log2 + 1)) < ((Finset.range (x / 2 + 1)).filter (fun q => q.Prime ∧ q % 4 = 1)).card
def H2 : Prop := ∀ x : ℕ, 132 ≤ x → x ≠ 132 → x / (8 * (x.log2 + 1)) < ((Finset.range (x / 2 + 1)).filter (fun q => q.Prime ∧ q % 4 = 1)).card
theorem main : H1 → H2 → OMA.R_oeis_a002145_R2.H1 := by
  intro hA hB x
  intro h1
  by_cases h : x = 132
  · exact hA x h1 h
  · exact hB x h1 h
end OMA.R_oeis_a002145_R2_H1_R1
