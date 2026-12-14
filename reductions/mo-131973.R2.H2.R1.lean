import OMAReductions.R_mo_131973_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_mo_131973_R2_H2_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 1000000 < p → p = 1000001 → ¬ (p ∣ ∑ k ∈ Finset.Ico 1 p, k ^ k)
def H2 : Prop := ∀ p : ℕ, p.Prime → 1000000 < p → p ≠ 1000001 → ¬ (p ∣ ∑ k ∈ Finset.Ico 1 p, k ^ k)
theorem main : H1 → H2 → OMA.R_mo_131973_R2.H2 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 1000001
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_mo_131973_R2_H2_R1
