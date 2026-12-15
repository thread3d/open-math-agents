import OMAReductions.R_mo_206581_R1
import Mathlib

open OMA.S_mo_206581 Filter

/-! Split at the least admissible value. -/

namespace OMA.R_mo_206581_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 1 ≤ k → k = 1 → ¬ Summable (fun n : ℕ => if (2 * p (n+1) - p n + 2*k).Prime then 1 / ((n : ℝ)+1) else 0)
def H2 : Prop := ∀ k : ℕ, 1 ≤ k → k ≠ 1 → ¬ Summable (fun n : ℕ => if (2 * p (n+1) - p n + 2*k).Prime then 1 / ((n : ℝ)+1) else 0)
theorem main : H1 → H2 → OMA.R_mo_206581_R1.H1 := by
  intro hA hB k
  intro h1
  by_cases h : k = 1
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_mo_206581_R1_H1_R1
