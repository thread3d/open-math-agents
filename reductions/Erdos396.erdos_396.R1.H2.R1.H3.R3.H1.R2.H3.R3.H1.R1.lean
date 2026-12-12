import OMAReductions.R_Erdos396_erdos_396_R1_H2_R1_H3_R3_H1_R2_H3_R3
import Mathlib

open Finset
open scoped Classical

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos396_erdos_396_R1_H2_R1_H3_R3_H1_R2_H3_R3_H1_R1

def H1 : Prop := ∀ m : ℕ, 0 < m → (∀ p : ℕ, p.Prime → m.factorization p ≤ m.centralBinom.factorization p) → m = 1 → m ∣ m.centralBinom
def H2 : Prop := ∀ m : ℕ, 0 < m → (∀ p : ℕ, p.Prime → m.factorization p ≤ m.centralBinom.factorization p) → m ≠ 1 → m ∣ m.centralBinom
theorem main : H1 → H2 → OMA.R_Erdos396_erdos_396_R1_H2_R1_H3_R3_H1_R2_H3_R3.H1 := by
  intro hA hB m
  intro h1
  intro h2
  by_cases h : m = 1
  · exact hA m h1 h2 h
  · exact hB m h1 h2 h
end OMA.R_Erdos396_erdos_396_R1_H2_R1_H3_R3_H1_R2_H3_R3_H1_R1
