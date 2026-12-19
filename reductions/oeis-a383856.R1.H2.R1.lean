import OMAReductions.R_oeis_a383856_R1
import Mathlib

open scoped BigOperators
open MeasureTheory Set Metric
open OMA.S_oeis_a383856

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a383856_R1_H2_R1

def H1 : Prop := ∀ d : ℕ, 0 < d → d < 64 → d = 1 → fitProbability 11 d ≤ fitProbability 11 5 ∧ fitProbability 12 d ≤ fitProbability 12 6 ∧ fitProbability 13 d ≤ fitProbability 13 8 ∧ fitProbability 14 d ≤ fitProbability 14 9 ∧ fitProbability 15 d ≤ fitProbability 15 11 ∧ fitProbability 16 d ≤ fitProbability 16 12
def H2 : Prop := ∀ d : ℕ, 0 < d → d < 64 → d ≠ 1 → fitProbability 11 d ≤ fitProbability 11 5 ∧ fitProbability 12 d ≤ fitProbability 12 6 ∧ fitProbability 13 d ≤ fitProbability 13 8 ∧ fitProbability 14 d ≤ fitProbability 14 9 ∧ fitProbability 15 d ≤ fitProbability 15 11 ∧ fitProbability 16 d ≤ fitProbability 16 12
theorem main : H1 → H2 → OMA.R_oeis_a383856_R1.H2 := by
  intro hA hB d
  intro h1
  intro h2
  by_cases h : d = 1
  · exact hA d h1 h2 h
  · exact hB d h1 h2 h
end OMA.R_oeis_a383856_R1_H2_R1
