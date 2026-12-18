import OMAReductions.R_oeis_a353006_R1
import Mathlib

open OMA.S_oeis_a353006

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a353006_R1_H3_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 5≤p → p = 5 → ∀ N : ℕ, ∃ n ≥ N, (a (n+1))^2 ≡ (a n)^2 [MOD p]
def H2 : Prop := ∀ p : ℕ, p.Prime → 5≤p → p ≠ 5 → ∀ N : ℕ, ∃ n ≥ N, (a (n+1))^2 ≡ (a n)^2 [MOD p]
theorem main : H1 → H2 → OMA.R_oeis_a353006_R1.H3 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 5
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_oeis_a353006_R1_H3_R1
