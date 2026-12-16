import OMAReductions.R_Arxiv_2501_03234_conjecture_1_1_R2
import Mathlib

open Finset

/-! Split at the least admissible value. -/

namespace OMA.R_Arxiv_2501_03234_conjecture_1_1_R2_H2_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 2 < p → p = 3 → 0 ≤ 5 * (∑ a ∈ (Ico 3 p).filter (fun a => Odd a ∧ 2 * a < p), ∑ j ∈ Ico 1 (p % a), (-1 : ℤ) ^ (a * j / (p % a))) + 2 * ∑ a ∈ (Ico 1 p).filter Odd, ((p / a : ℕ) : ℤ)
def H2 : Prop := ∀ p : ℕ, p.Prime → 2 < p → p ≠ 3 → 0 ≤ 5 * (∑ a ∈ (Ico 3 p).filter (fun a => Odd a ∧ 2 * a < p), ∑ j ∈ Ico 1 (p % a), (-1 : ℤ) ^ (a * j / (p % a))) + 2 * ∑ a ∈ (Ico 1 p).filter Odd, ((p / a : ℕ) : ℤ)
theorem main : H1 → H2 → OMA.R_Arxiv_2501_03234_conjecture_1_1_R2.H2 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 3
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_Arxiv_2501_03234_conjecture_1_1_R2_H2_R1
