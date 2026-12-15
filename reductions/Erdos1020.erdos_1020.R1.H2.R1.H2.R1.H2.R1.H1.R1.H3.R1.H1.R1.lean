import OMAReductions.R_Erdos1020_erdos_1020_R1_H2_R1_H2_R1_H2_R1_H1_R1_H3_R1
import Mathlib

open Finset UV FinsetFamily
open Finset Erdos1020
open Finset Nat
open scoped FinsetFamily
open R4K5LadderR1

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1020_erdos_1020_R1_H2_R1_H2_R1_H2_R1_H1_R1_H3_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 14 ≤ n → n = 14 → Erdos1020.f n 3 5 = max ((14 : ℕ).choose 3) (n.choose 3 - (n - 4).choose 3)
def H2 : Prop := ∀ n : ℕ, 14 ≤ n → n ≠ 14 → Erdos1020.f n 3 5 = max ((14 : ℕ).choose 3) (n.choose 3 - (n - 4).choose 3)
theorem main : H1 → H2 → OMA.R_Erdos1020_erdos_1020_R1_H2_R1_H2_R1_H2_R1_H1_R1_H3_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 14
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_Erdos1020_erdos_1020_R1_H2_R1_H2_R1_H2_R1_H1_R1_H3_R1_H1_R1
