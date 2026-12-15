import OMAReductions.R_Erdos889_erdos_889_variants_v1_eq_1_finite_R1
import Mathlib

open Finset Nat

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos889_erdos_889_variants_v1_eq_1_finite_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 0 < n → n = 1 → (Erdos889.v_l 1 n = 1 ↔ ∀ k : ℕ, 1 ≤ k → k ^ 2 < n → ((n + k).primeFactors.filter (fun p ↦ k < p)).card ≤ 1)
def H2 : Prop := ∀ n : ℕ, 0 < n → n ≠ 1 → (Erdos889.v_l 1 n = 1 ↔ ∀ k : ℕ, 1 ≤ k → k ^ 2 < n → ((n + k).primeFactors.filter (fun p ↦ k < p)).card ≤ 1)
theorem main : H1 → H2 → OMA.R_Erdos889_erdos_889_variants_v1_eq_1_finite_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_Erdos889_erdos_889_variants_v1_eq_1_finite_R1_H1_R1
