import OMAReductions.R_oeis_a119486_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a119486_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 3 ∣ n → 9 ≤ n → n = 9 → ¬ OMA.S_oeis_a119486.Generated n {3, 4, n - 3, n - 2}
def H2 : Prop := ∀ n : ℕ, 3 ∣ n → 9 ≤ n → n ≠ 9 → ¬ OMA.S_oeis_a119486.Generated n {3, 4, n - 3, n - 2}
theorem main : H1 → H2 → OMA.R_oeis_a119486_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 9
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a119486_R1_H1_R1
