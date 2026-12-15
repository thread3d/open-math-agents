import OMAReductions.R_mo_497120_R1
import Mathlib

open OMA.S_mo_497120

/-! Split at the least admissible value. -/

namespace OMA.R_mo_497120_R1_H2_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 17 ≤ p → jacobiSym p 3 = - jacobiSym p 13 → p = 17 → (p : ℤ) ^ 2 ∣ ∑ k ∈ Finset.range p, OMA.S_mo_497120.D k * OMA.S_mo_497120.v k
def H2 : Prop := ∀ p : ℕ, p.Prime → 17 ≤ p → jacobiSym p 3 = - jacobiSym p 13 → p ≠ 17 → (p : ℤ) ^ 2 ∣ ∑ k ∈ Finset.range p, OMA.S_mo_497120.D k * OMA.S_mo_497120.v k
theorem main : H1 → H2 → OMA.R_mo_497120_R1.H2 := by
  intro hA hB p
  intro h1
  intro h2
  intro h3
  by_cases h : p = 17
  · exact hA p h1 h2 h3 h
  · exact hB p h1 h2 h3 h
end OMA.R_mo_497120_R1_H2_R1
