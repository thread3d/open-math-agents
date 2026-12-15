import OMAReductions.R_oeis_a397263_R1_H2_R1
import Mathlib

open Finset OMA.S_oeis_a397263

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a397263_R1_H2_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 50000 < n → n = 50001 → 3*n / (2 * Nat.log 2 n) < ((Ioc (n*n) (n*(n+2))).filter (fun m => n*(n+2) < m.minFac^3)).card
def H2 : Prop := ∀ n : ℕ, 50000 < n → n ≠ 50001 → 3*n / (2 * Nat.log 2 n) < ((Ioc (n*n) (n*(n+2))).filter (fun m => n*(n+2) < m.minFac^3)).card
theorem main : H1 → H2 → OMA.R_oeis_a397263_R1_H2_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 50001
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a397263_R1_H2_R1_H1_R1
