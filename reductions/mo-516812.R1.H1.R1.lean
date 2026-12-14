import OMAReductions.R_mo_516812_R1
import Mathlib

open Finset
open OMA.S_mo_516812
open OMA.NearRepunit

/-! Split at the least admissible value. -/

namespace OMA.R_mo_516812_R1_H1_R1

def H1 : Prop := ∀ b : ℕ, 19 ≤ b → b = 19 → ∃ n k : ℕ, 3 ≤ n ∧ 1 ≤ k ∧ k ≤ n-2 ∧ (R n b-b^k).Prime
def H2 : Prop := ∀ b : ℕ, 19 ≤ b → b ≠ 19 → ∃ n k : ℕ, 3 ≤ n ∧ 1 ≤ k ∧ k ≤ n-2 ∧ (R n b-b^k).Prime
theorem main : H1 → H2 → OMA.R_mo_516812_R1.H1 := by
  intro hA hB b
  intro h1
  by_cases h : b = 19
  · exact hA b h1 h
  · exact hB b h1 h
end OMA.R_mo_516812_R1_H1_R1
