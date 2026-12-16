import OMAReductions.R_RamanujanTau_lehmer_ramanujan_tau_R1_H4_R1_H2_R1_H2_R1_H2_R1
import Mathlib

open ArithmeticFunction RamanujanTau

/-! Split at the least admissible value. -/

namespace OMA.R_RamanujanTau_lehmer_ramanujan_tau_R1_H4_R1_H2_R1_H2_R1_H2_R1_H3_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 3316799 ≤ p → p % 331680 = 331679 → (p % 7 = 3 ∨ p % 7 = 5 ∨ p % 7 = 6) → (τ p : ZMod 23) = 0 → p = 3316799 → τ p ≠ 0
def H2 : Prop := ∀ p : ℕ, p.Prime → 3316799 ≤ p → p % 331680 = 331679 → (p % 7 = 3 ∨ p % 7 = 5 ∨ p % 7 = 6) → (τ p : ZMod 23) = 0 → p ≠ 3316799 → τ p ≠ 0
theorem main : H1 → H2 → OMA.R_RamanujanTau_lehmer_ramanujan_tau_R1_H4_R1_H2_R1_H2_R1_H2_R1.H3 := by
  intro hA hB p
  intro h1
  intro h2
  intro h3
  intro h4
  intro h5
  by_cases h : p = 3316799
  · exact hA p h1 h2 h3 h4 h5 h
  · exact hB p h1 h2 h3 h4 h5 h
end OMA.R_RamanujanTau_lehmer_ramanujan_tau_R1_H4_R1_H2_R1_H2_R1_H2_R1_H3_R1
