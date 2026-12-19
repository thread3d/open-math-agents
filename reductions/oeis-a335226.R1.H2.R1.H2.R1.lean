import OMAReductions.R_oeis_a335226_R1_H2_R1
import Mathlib

open OMA.S_oeis_a335226

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a335226_R1_H2_R1_H2_R1

def H1 : Prop := ∀ m : ℕ, 22564 < m → ¬ m.Prime → m = 22565 → ((Finset.range (4*m+1)).filter (fun p => p.Prime ∧ p ≠ 2 ∧ (4*m-p).Prime ∧ 4*m-p ≠ 2 ∧ p % 4 = 1)).card ≤ ((Finset.range (2*m+1)).filter (fun p => p.Prime ∧ p ≠ 2 ∧ (2*m-p).Prime ∧ 2*m-p ≠ 2)).card
def H2 : Prop := ∀ m : ℕ, 22564 < m → ¬ m.Prime → m ≠ 22565 → ((Finset.range (4*m+1)).filter (fun p => p.Prime ∧ p ≠ 2 ∧ (4*m-p).Prime ∧ 4*m-p ≠ 2 ∧ p % 4 = 1)).card ≤ ((Finset.range (2*m+1)).filter (fun p => p.Prime ∧ p ≠ 2 ∧ (2*m-p).Prime ∧ 2*m-p ≠ 2)).card
theorem main : H1 → H2 → OMA.R_oeis_a335226_R1_H2_R1.H2 := by
  intro hA hB m
  intro h1
  intro h2
  by_cases h : m = 22565
  · exact hA m h1 h2 h
  · exact hB m h1 h2 h
end OMA.R_oeis_a335226_R1_H2_R1_H2_R1
