import OMAReductions.R_oeis_a227938_R1
import Mathlib

open OMA.S_oeis_a227938

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a227938_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 1000 < n → n = 1001 → Nat.nth InA227938 (n - 1) < 2 * n
def H2 : Prop := ∀ n : ℕ, 1000 < n → n ≠ 1001 → Nat.nth InA227938 (n - 1) < 2 * n
theorem main : H1 → H2 → OMA.R_oeis_a227938_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1001
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a227938_R1_H2_R1
