import OMAReductions.R_oeis_a002145_R3_H1_R1
import Mathlib

open Finset

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a002145_R3_H1_R1_H1_R1

def H1 : Prop := ∀ e : ℕ, 32768 ≤ e → e < 2^26 → e % 2 = 0 → e = 32768 → 5*e ≤ 2*(e.log2+1)^2 * ((range (e+1)).filter (fun r => r.Prime ∧ r%2=1 ∧ (e-r).Prime ∧ (e-r)%2=1)).card
def H2 : Prop := ∀ e : ℕ, 32768 ≤ e → e < 2^26 → e % 2 = 0 → e ≠ 32768 → 5*e ≤ 2*(e.log2+1)^2 * ((range (e+1)).filter (fun r => r.Prime ∧ r%2=1 ∧ (e-r).Prime ∧ (e-r)%2=1)).card
theorem main : H1 → H2 → OMA.R_oeis_a002145_R3_H1_R1.H1 := by
  intro hA hB e
  intro h1
  intro h2
  intro h3
  by_cases h : e = 32768
  · exact hA e h1 h2 h3 h
  · exact hB e h1 h2 h3 h
end OMA.R_oeis_a002145_R3_H1_R1_H1_R1
