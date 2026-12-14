import OMAReductions.R_mo_289614_R1
import Mathlib

open OMA.S_mo_289614 (q)

/-! Split at the least admissible value. -/

namespace OMA.R_mo_289614_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 1 ≤ k → 6 ≤ q (k - 1) + 1 → k = 1 → ∃ i < k, (q (k - 1) + 1 - q i).Prime
def H2 : Prop := ∀ k : ℕ, 1 ≤ k → 6 ≤ q (k - 1) + 1 → k ≠ 1 → ∃ i < k, (q (k - 1) + 1 - q i).Prime
theorem main : H1 → H2 → OMA.R_mo_289614_R1.H1 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 1
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_mo_289614_R1_H1_R1
