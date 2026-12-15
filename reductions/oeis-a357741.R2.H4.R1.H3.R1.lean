import OMAReductions.R_oeis_a357741_R2_H4_R1
import Mathlib

open OMA.S_oeis_a357741

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a357741_R2_H4_R1_H3_R1

def H1 : Prop := ∀ x : ℕ, 10^12 ≤ x → x < 10^17 → x = 1000000000000 → 7 * semiprimeIndex (min (10^17) (x+x/128)) < x ∧ min (10^17) (x+x/128) < 11 * semiprimeIndex x
def H2 : Prop := ∀ x : ℕ, 10^12 ≤ x → x < 10^17 → x ≠ 1000000000000 → 7 * semiprimeIndex (min (10^17) (x+x/128)) < x ∧ min (10^17) (x+x/128) < 11 * semiprimeIndex x
theorem main : H1 → H2 → OMA.R_oeis_a357741_R2_H4_R1.H3 := by
  intro hA hB x
  intro h1
  intro h2
  by_cases h : x = 1000000000000
  · exact hA x h1 h2 h
  · exact hB x h1 h2 h
end OMA.R_oeis_a357741_R2_H4_R1_H3_R1
