import OMAReductions.R_OeisA228624_conjecture_1_R2
import Mathlib

open Polynomial
open Polynomial Finset Matrix
open scoped Matrix
open Polynomial Matrix OMA.HankelExtension
open Polynomial OMA.HankelExtension OMA.SquareHankel OeisA228624

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA228624_conjecture_1_R2_H2_R1

def H1 : Prop := ∀ m : ℕ, 21 ≤ m → a m = 0 → a (m+1) = 0 → m = 21 → a (m+2) = 0
def H2 : Prop := ∀ m : ℕ, 21 ≤ m → a m = 0 → a (m+1) = 0 → m ≠ 21 → a (m+2) = 0
theorem main : H1 → H2 → OMA.R_OeisA228624_conjecture_1_R2.H2 := by
  intro hA hB m
  intro h1
  intro h2
  intro h3
  by_cases h : m = 21
  · exact hA m h1 h2 h3 h
  · exact hB m h1 h2 h3 h
end OMA.R_OeisA228624_conjecture_1_R2_H2_R1
