import OMAReductions.R_Erdos1020_erdos_1020_R1_H2_R1_H2_R1_H2_R1_H1_R1_H4_R1_H1_R1
import Mathlib

open Finset UV FinsetFamily
open Finset Erdos1020
open Finset Nat
open scoped FinsetFamily
open R4K6LadderR1

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1020_erdos_1020_R1_H2_R1_H2_R1_H2_R1_H1_R1_H4_R1_H1_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 17 ≤ n → n = 17 → Erdos1020.f n 3 6 = max ((17 : ℕ).choose 3) (n.choose 3 - (n - 5).choose 3)
def H2 : Prop := ∀ n : ℕ, 17 ≤ n → n ≠ 17 → Erdos1020.f n 3 6 = max ((17 : ℕ).choose 3) (n.choose 3 - (n - 5).choose 3)
theorem main : H1 → H2 → OMA.R_Erdos1020_erdos_1020_R1_H2_R1_H2_R1_H2_R1_H1_R1_H4_R1_H1_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 17
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_Erdos1020_erdos_1020_R1_H2_R1_H2_R1_H2_R1_H1_R1_H4_R1_H1_R1_H1_R1
