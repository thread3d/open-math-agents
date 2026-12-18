import OMAReductions.R_oeis_a330777_R1
import Mathlib

open OMA.S_oeis_a330777
open scoped goldenRatio

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a330777_R1_H1_R1

def H1 : Prop := ∀ m : ℕ, Odd m → 2 ≤ m → ¬ m.Prime → m = 9 → (2 * m).divisors.card ≠ (lucas (2 * m)).divisors.card
def H2 : Prop := ∀ m : ℕ, Odd m → 2 ≤ m → ¬ m.Prime → m ≠ 9 → (2 * m).divisors.card ≠ (lucas (2 * m)).divisors.card
theorem main : H1 → H2 → OMA.R_oeis_a330777_R1.H1 := by
  intro hA hB m
  intro h1
  intro h2
  intro h3
  by_cases h : m = 9
  · exact hA m h1 h2 h3 h
  · exact hB m h1 h2 h3 h
end OMA.R_oeis_a330777_R1_H1_R1
