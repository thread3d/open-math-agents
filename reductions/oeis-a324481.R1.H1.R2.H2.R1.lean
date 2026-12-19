import OMAReductions.R_oeis_a324481_R1_H1_R2
import Mathlib

open Function
open OMA.S_oeis_a324481
open scoped Classical

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a324481_R1_H1_R2_H2_R1

def H1 : Prop := ∀ k : ℕ, 400 ≤ k → ((step^[k] init).2.2.1) % 2 = 0 → k = 400 → 8 * (val k) ^ 2 ≤ 25 * k
def H2 : Prop := ∀ k : ℕ, 400 ≤ k → ((step^[k] init).2.2.1) % 2 = 0 → k ≠ 400 → 8 * (val k) ^ 2 ≤ 25 * k
theorem main : H1 → H2 → OMA.R_oeis_a324481_R1_H1_R2.H2 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 400
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_oeis_a324481_R1_H1_R2_H2_R1
