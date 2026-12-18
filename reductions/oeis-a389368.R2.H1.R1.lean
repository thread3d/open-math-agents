import OMAReductions.R_oeis_a389368_R2
import Mathlib

open OMA.S_oeis_a389368
open Filter

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a389368_R2_H1_R1

def H1 : Prop := ∀ x : ℕ, 1 < x → ¬2∣x → ¬3∣x → x = 5 → ¬ Tendsto (fun j : ℕ => a^[j] x) atTop atTop
def H2 : Prop := ∀ x : ℕ, 1 < x → ¬2∣x → ¬3∣x → x ≠ 5 → ¬ Tendsto (fun j : ℕ => a^[j] x) atTop atTop
theorem main : H1 → H2 → OMA.R_oeis_a389368_R2.H1 := by
  intro hA hB x
  intro h1
  intro h2
  intro h3
  by_cases h : x = 5
  · exact hA x h1 h2 h3 h
  · exact hB x h1 h2 h3 h
end OMA.R_oeis_a389368_R2_H1_R1
