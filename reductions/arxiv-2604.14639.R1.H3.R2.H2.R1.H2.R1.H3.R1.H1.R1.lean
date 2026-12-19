import OMAReductions.R_arxiv_2604_14639_R1_H3_R2_H2_R1_H2_R1_H3_R1
import Mathlib

open Finset

/-! Split at the least admissible value. -/

namespace OMA.R_arxiv_2604_14639_R1_H3_R2_H2_R1_H2_R1_H3_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 1 ≤ k → k = 1 → (∑ i ∈ Finset.range (k + 1), ((3 * k + 1).choose i) ^ 3) * (∑ i ∈ Finset.range (k + 2), ((k + 1).choose i) ^ 3) ≠ (∑ i ∈ Finset.range (k + 2), ((3 * k + 1).choose i) ^ 3) * (∑ i ∈ Finset.range (k + 1), (k.choose i) ^ 3)
def H2 : Prop := ∀ k : ℕ, 1 ≤ k → k ≠ 1 → (∑ i ∈ Finset.range (k + 1), ((3 * k + 1).choose i) ^ 3) * (∑ i ∈ Finset.range (k + 2), ((k + 1).choose i) ^ 3) ≠ (∑ i ∈ Finset.range (k + 2), ((3 * k + 1).choose i) ^ 3) * (∑ i ∈ Finset.range (k + 1), (k.choose i) ^ 3)
theorem main : H1 → H2 → OMA.R_arxiv_2604_14639_R1_H3_R2_H2_R1_H2_R1_H3_R1.H1 := by
  intro hA hB k
  intro h1
  by_cases h : k = 1
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_arxiv_2604_14639_R1_H3_R2_H2_R1_H2_R1_H3_R1_H1_R1
