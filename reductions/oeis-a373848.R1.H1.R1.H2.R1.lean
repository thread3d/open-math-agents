import OMAReductions.R_oeis_a373848_R1_H1_R1
import Mathlib

open OMA.S_oeis_a373848 OMA.R_oeis_a373848_R1

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a373848_R1_H1_R1_H2_R1

def H1 : Prop := ∀ q : ℕ, q.Prime → 17 ≤ q → (q % 15015 = 1 ∨ 625 ∣ 2+q ∨ 2401 ∣ 2+q ∨ 161051 ∣ 2+q ∨ 815730721 ∣ 2+q) → q = 17 → pbe (2*q) ≠ 2+q
def H2 : Prop := ∀ q : ℕ, q.Prime → 17 ≤ q → (q % 15015 = 1 ∨ 625 ∣ 2+q ∨ 2401 ∣ 2+q ∨ 161051 ∣ 2+q ∨ 815730721 ∣ 2+q) → q ≠ 17 → pbe (2*q) ≠ 2+q
theorem main : H1 → H2 → OMA.R_oeis_a373848_R1_H1_R1.H2 := by
  intro hA hB q
  intro h1
  intro h2
  intro h3
  by_cases h : q = 17
  · exact hA q h1 h2 h3 h
  · exact hB q h1 h2 h3 h
end OMA.R_oeis_a373848_R1_H1_R1_H2_R1
