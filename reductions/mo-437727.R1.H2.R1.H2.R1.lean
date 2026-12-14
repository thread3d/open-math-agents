import OMAReductions.R_mo_437727_R1_H2_R1
import Mathlib

open OMA.S_mo_437727

/-! Split at the least admissible value. -/

namespace OMA.R_mo_437727_R1_H2_R1_H2_R1

def H1 : Prop := ∀ x : ℕ, 60 < x → ¬ x.Prime → x = 61 → ∃ n : ℕ, (step^[n] x).Prime
def H2 : Prop := ∀ x : ℕ, 60 < x → ¬ x.Prime → x ≠ 61 → ∃ n : ℕ, (step^[n] x).Prime
theorem main : H1 → H2 → OMA.R_mo_437727_R1_H2_R1.H2 := by
  intro hA hB x
  intro h1
  intro h2
  by_cases h : x = 61
  · exact hA x h1 h2 h
  · exact hB x h1 h2 h
end OMA.R_mo_437727_R1_H2_R1_H2_R1
