import OMAReductions.R_Arxiv_2501_03234_conjecture_1_1_R2_H1_R1
import Mathlib

open Finset
open OMA.R_Arxiv_2501_03234_conjecture_1_1_R2 (neg_one_pow_eq)

/-! Split at the least admissible value. -/

namespace OMA.R_Arxiv_2501_03234_conjecture_1_1_R2_H1_R1_H2_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 128 ≤ p → p = 3 → 0 ≤ 5 * (∑ r ∈ (Ico 1 p).filter (fun r => Even r ∧ 2 * r < p), ((∑ j ∈ Ico 1 p, (-1 : ℤ) ^ (j + r * j % p + 1)) - 1)) + 2 * ∑ a ∈ (Ico 1 p).filter Odd, ((p / a : ℕ) : ℤ)
def H2 : Prop := ∀ p : ℕ, p.Prime → 128 ≤ p → p ≠ 3 → 0 ≤ 5 * (∑ r ∈ (Ico 1 p).filter (fun r => Even r ∧ 2 * r < p), ((∑ j ∈ Ico 1 p, (-1 : ℤ) ^ (j + r * j % p + 1)) - 1)) + 2 * ∑ a ∈ (Ico 1 p).filter Odd, ((p / a : ℕ) : ℤ)
theorem main : H1 → H2 → OMA.R_Arxiv_2501_03234_conjecture_1_1_R2_H1_R1.H2 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 3
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_Arxiv_2501_03234_conjecture_1_1_R2_H1_R1_H2_R1
