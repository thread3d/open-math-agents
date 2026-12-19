import OMAReductions.R_Erdos396_erdos_396_R1_H2_R2_H2_R3_H2_R3_H3_R3_H4_R2_H2_R1
import Mathlib

open Finset
open scoped Classical

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos396_erdos_396_R1_H2_R2_H2_R3_H2_R3_H3_R3_H4_R2_H2_R1_H1_R1

def H1 : Prop := ∀ L : ℕ, 6 ≤ L → L = 6 → (∀ M N : ℕ, ∃ r ≥ N, ∃ X ≥ N, 2^(32*L*(2*r)^3) ≤ X ∧ X < 2^r * ((Ico M X).filter (fun m => ∀ i < L, ∀ p : ℕ, p.Prime → 2 * L < p → (m + L - i).factorization p = 1 → p ∣ (m + L - i).centralBinom)).card)
def H2 : Prop := ∀ L : ℕ, 6 ≤ L → L ≠ 6 → (∀ M N : ℕ, ∃ r ≥ N, ∃ X ≥ N, 2^(32*L*(2*r)^3) ≤ X ∧ X < 2^r * ((Ico M X).filter (fun m => ∀ i < L, ∀ p : ℕ, p.Prime → 2 * L < p → (m + L - i).factorization p = 1 → p ∣ (m + L - i).centralBinom)).card)
theorem main : H1 → H2 → OMA.R_Erdos396_erdos_396_R1_H2_R2_H2_R3_H2_R3_H3_R3_H4_R2_H2_R1.H1 := by
  intro hA hB L
  intro h1
  by_cases h : L = 6
  · exact hA L h1 h
  · exact hB L h1 h
end OMA.R_Erdos396_erdos_396_R1_H2_R2_H2_R3_H2_R3_H3_R3_H4_R2_H2_R1_H1_R1
