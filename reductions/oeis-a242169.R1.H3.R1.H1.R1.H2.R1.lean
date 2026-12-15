import OMAReductions.R_oeis_a242169_R1_H3_R1_H1_R1
import Mathlib

open Finset OMA.S_oeis_a242169

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a242169_R1_H3_R1_H1_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 64 < n → n = 65 → (∏ p ∈ (range (2*n+1)).filter (fun p => p.Prime ∧ p^2 ∣ franel n), p ^ (padicValNat p (franel n) - 1)) ≤ 2 ^ (n-n/2)
def H2 : Prop := ∀ n : ℕ, 64 < n → n ≠ 65 → (∏ p ∈ (range (2*n+1)).filter (fun p => p.Prime ∧ p^2 ∣ franel n), p ^ (padicValNat p (franel n) - 1)) ≤ 2 ^ (n-n/2)
theorem main : H1 → H2 → OMA.R_oeis_a242169_R1_H3_R1_H1_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 65
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a242169_R1_H3_R1_H1_R1_H2_R1
