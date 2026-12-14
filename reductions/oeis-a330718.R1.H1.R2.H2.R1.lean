import OMAReductions.R_oeis_a330718_R1_H1_R2
import Mathlib

open OMA.S_oeis_a330718

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a330718_R1_H1_R2_H2_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 5≤p → p = 5 → ¬(p:ℤ)^5 ∣ OMA.S_oeis_a330718.a p
def H2 : Prop := ∀ p : ℕ, p.Prime → 5≤p → p ≠ 5 → ¬(p:ℤ)^5 ∣ OMA.S_oeis_a330718.a p
theorem main : H1 → H2 → OMA.R_oeis_a330718_R1_H1_R2.H2 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 5
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_oeis_a330718_R1_H1_R2_H2_R1
