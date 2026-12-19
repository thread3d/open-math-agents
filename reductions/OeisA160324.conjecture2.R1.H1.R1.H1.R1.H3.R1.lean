import OMAReductions.R_OeisA160324_conjecture2_R1_H1_R1_H1_R1
import Mathlib

open OeisA160324

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA160324_conjecture2_R1_H1_R1_H1_R1_H3_R1

def H1 : Prop := ∀ n : ℕ, 1000 ≤ n → n = 1000 → (∑ u ∈ Finset.range ((24 * n + 4).sqrt + 1), ∑ v ∈ Finset.range ((24 * n + 4).sqrt + 1), ∑ w ∈ Finset.range ((24 * n + 4).sqrt + 1), if u % 2 = 1 ∧ u ^ 2 + 3 * v ^ 2 + 24 * w ^ 2 = 24 * n + 4 then 1 else 0) ≤ 16 * a n
def H2 : Prop := ∀ n : ℕ, 1000 ≤ n → n ≠ 1000 → (∑ u ∈ Finset.range ((24 * n + 4).sqrt + 1), ∑ v ∈ Finset.range ((24 * n + 4).sqrt + 1), ∑ w ∈ Finset.range ((24 * n + 4).sqrt + 1), if u % 2 = 1 ∧ u ^ 2 + 3 * v ^ 2 + 24 * w ^ 2 = 24 * n + 4 then 1 else 0) ≤ 16 * a n
theorem main : H1 → H2 → OMA.R_OeisA160324_conjecture2_R1_H1_R1_H1_R1.H3 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1000
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_OeisA160324_conjecture2_R1_H1_R1_H1_R1_H3_R1
