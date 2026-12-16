import OMAReductions.R_oeis_a228615_R1
import Mathlib

open Matrix

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a228615_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, 12 ≤ k → k = 12 → (Matrix.of (fun i j : Fin k => if (2*(3*(i.val+j.val+2))-1).Prime ∧ (2*(3*(i.val+j.val+2))+1).Prime then (1:ℤ) else 0)).det ≠ 0
def H2 : Prop := ∀ k : ℕ, 12 ≤ k → k ≠ 12 → (Matrix.of (fun i j : Fin k => if (2*(3*(i.val+j.val+2))-1).Prime ∧ (2*(3*(i.val+j.val+2))+1).Prime then (1:ℤ) else 0)).det ≠ 0
theorem main : H1 → H2 → OMA.R_oeis_a228615_R1.H2 := by
  intro hA hB k
  intro h1
  by_cases h : k = 12
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_oeis_a228615_R1_H2_R1
