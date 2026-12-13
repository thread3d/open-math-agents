import OMAReductions.R_erdos_451_R1
import Mathlib

open Filter
open OMA.S_erdos_451 (good leastGood)

/-! Split at the least admissible value. -/

namespace OMA.R_erdos_451_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 1 ≤ k → k = 1 → ∃ n : ℕ, leastGood k n
def H2 : Prop := ∀ k : ℕ, 1 ≤ k → k ≠ 1 → ∃ n : ℕ, leastGood k n
theorem main : H1 → H2 → OMA.R_erdos_451_R1.H1 := by
  intro hA hB k
  intro h1
  by_cases h : k = 1
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_erdos_451_R1_H1_R1
