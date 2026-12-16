import OMAReductions.R_RamanujanTau_lehmer_ramanujan_tau_R1_H4_R1_H2_R1_H2_R2
import Mathlib

open RamanujanTau OMA.R_RamanujanTau_lehmer_ramanujan_tau_R1

/-! Split at the least admissible value. -/

namespace OMA.R_RamanujanTau_lehmer_ramanujan_tau_R1_H4_R1_H2_R1_H2_R2_H2_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 1857407 ≤ p → p % 66336 = 66335 → p = 1857407 → τ p ≠ 0
def H2 : Prop := ∀ p : ℕ, p.Prime → 1857407 ≤ p → p % 66336 = 66335 → p ≠ 1857407 → τ p ≠ 0
theorem main : H1 → H2 → OMA.R_RamanujanTau_lehmer_ramanujan_tau_R1_H4_R1_H2_R1_H2_R2.H2 := by
  intro hA hB p
  intro h1
  intro h2
  intro h3
  by_cases h : p = 1857407
  · exact hA p h1 h2 h3 h
  · exact hB p h1 h2 h3 h
end OMA.R_RamanujanTau_lehmer_ramanujan_tau_R1_H4_R1_H2_R1_H2_R2_H2_R1
