import OMAReductions.R_erdos_334_R1
import Mathlib

open OMA.S_erdos_334

/-! Split at the least admissible value. -/

namespace OMA.R_erdos_334_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, 3 ≤ k → k = 3 → ∀ᶠ n in Filter.atTop, (bestSmoothBound n) ^ k ≤ n
def H2 : Prop := ∀ k : ℕ, 3 ≤ k → k ≠ 3 → ∀ᶠ n in Filter.atTop, (bestSmoothBound n) ^ k ≤ n
theorem main : H1 → H2 → OMA.R_erdos_334_R1.H2 := by
  intro hA hB k
  intro h1
  by_cases h : k = 3
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_erdos_334_R1_H2_R1
