import OMAReductions.R_oeis_a357994_R1
import Mathlib

open OMA.S_oeis_a357994
open OMA.S_oeis_a357994 Sycamore357994

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a357994_R1_H2_R1

def H1 : Prop := ∀ m : ℕ, 0 < m → 2 ∣ m → m = 2 → ∃ j, 1 ≤ j ∧ a j = m
def H2 : Prop := ∀ m : ℕ, 0 < m → 2 ∣ m → m ≠ 2 → ∃ j, 1 ≤ j ∧ a j = m
theorem main : H1 → H2 → OMA.R_oeis_a357994_R1.H2 := by
  intro hA hB m
  intro h1
  intro h2
  by_cases h : m = 2
  · exact hA m h1 h2 h
  · exact hB m h1 h2 h
end OMA.R_oeis_a357994_R1_H2_R1
