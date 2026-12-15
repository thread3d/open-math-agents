import OMAReductions.R_oeis_a290281_R1
import Mathlib

open OMA.S_oeis_a290281

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a290281_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, 1 ≤ k → ¬ Squarefree k → (k - 1) % k.totient = carmichael k → k = 1 → k - 1 < 2 * k.totient
def H2 : Prop := ∀ k : ℕ, 1 ≤ k → ¬ Squarefree k → (k - 1) % k.totient = carmichael k → k ≠ 1 → k - 1 < 2 * k.totient
theorem main : H1 → H2 → OMA.R_oeis_a290281_R1.H2 := by
  intro hA hB k
  intro h1
  intro h2
  intro h3
  by_cases h : k = 1
  · exact hA k h1 h2 h3 h
  · exact hB k h1 h2 h3 h
end OMA.R_oeis_a290281_R1_H2_R1
