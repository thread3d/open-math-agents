import OMAReductions.R_Erdos1020_erdos_1020_R1_H2_R1_H2_R1_H2_R1_H1_R1_H4_R1_H2_R1
import Mathlib

open Finset UV FinsetFamily
open Finset Erdos1020
open Finset

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1020_erdos_1020_R1_H2_R1_H2_R1_H2_R1_H1_R1_H4_R1_H2_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 12 < n → n < 18 → n = 13 → Erdos1020.f n 4 3 ≤ max ((11 : ℕ).choose 4) (n.choose 4 - (n - 2).choose 4)
def H2 : Prop := ∀ n : ℕ, 12 < n → n < 18 → n ≠ 13 → Erdos1020.f n 4 3 ≤ max ((11 : ℕ).choose 4) (n.choose 4 - (n - 2).choose 4)
theorem main : H1 → H2 → OMA.R_Erdos1020_erdos_1020_R1_H2_R1_H2_R1_H2_R1_H1_R1_H4_R1_H2_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 13
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_Erdos1020_erdos_1020_R1_H2_R1_H2_R1_H2_R1_H1_R1_H4_R1_H2_R1_H2_R1
