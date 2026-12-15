import OMAReductions.R_Brocard_brocard_conjecture_R3
import Mathlib

open Finset

/-! Split at the least admissible value. -/

namespace OMA.R_Brocard_brocard_conjecture_R3_H2_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 70500000000000 ≤ p → p = 70500000000000 → ∑ j ∈ range p, ((∑ r ∈ (Ioc (p^2+j) (p^2+j+3*p)).filter Nat.Prime, Real.log r) - 3*(p : ℝ))^2 < (p : ℝ)^3
def H2 : Prop := ∀ p : ℕ, p.Prime → 70500000000000 ≤ p → p ≠ 70500000000000 → ∑ j ∈ range p, ((∑ r ∈ (Ioc (p^2+j) (p^2+j+3*p)).filter Nat.Prime, Real.log r) - 3*(p : ℝ))^2 < (p : ℝ)^3
theorem main : H1 → H2 → OMA.R_Brocard_brocard_conjecture_R3.H2 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 70500000000000
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_Brocard_brocard_conjecture_R3_H2_R1
