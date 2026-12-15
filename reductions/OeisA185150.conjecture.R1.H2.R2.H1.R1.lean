import OMAReductions.R_OeisA185150_conjecture_R1_H2_R2
import Mathlib

open Finset

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA185150_conjecture_R1_H2_R2_H1_R1

def H1 : Prop := ∀ n : ℕ, 10 ^ 9 + 100 < n → n = 1000000101 → 9 * (n / n.log2) < 4 * ((Ioo (n^2) ((n+1)^2)).filter (fun m => (n+1)^2 ≤ m.minFac^3)).card
def H2 : Prop := ∀ n : ℕ, 10 ^ 9 + 100 < n → n ≠ 1000000101 → 9 * (n / n.log2) < 4 * ((Ioo (n^2) ((n+1)^2)).filter (fun m => (n+1)^2 ≤ m.minFac^3)).card
theorem main : H1 → H2 → OMA.R_OeisA185150_conjecture_R1_H2_R2.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1000000101
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_OeisA185150_conjecture_R1_H2_R2_H1_R1
