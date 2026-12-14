import OMAReductions.R_mo_378298_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_mo_378298_R1_H2_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 36000 < p → p = 36001 → ∃ q : ℕ, q.Prime ∧ p < q ∧ ((p + q) / 2).Prime
def H2 : Prop := ∀ p : ℕ, p.Prime → 36000 < p → p ≠ 36001 → ∃ q : ℕ, q.Prime ∧ p < q ∧ ((p + q) / 2).Prime
theorem main : H1 → H2 → OMA.R_mo_378298_R1.H2 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 36001
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_mo_378298_R1_H2_R1
