import OMAReductions.R_Arxiv_2501_03234_conjecture_4_1_R1
import Mathlib

open Finset

/-! Split at the least admissible value. -/

namespace OMA.R_Arxiv_2501_03234_conjecture_4_1_R1_H1_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 5 < p → p < 100000 → p = 7 → (p : ℤ) < Arxiv.«2501.03234».S p
def H2 : Prop := ∀ p : ℕ, p.Prime → 5 < p → p < 100000 → p ≠ 7 → (p : ℤ) < Arxiv.«2501.03234».S p
theorem main : H1 → H2 → OMA.R_Arxiv_2501_03234_conjecture_4_1_R1.H1 := by
  intro hA hB p
  intro h1
  intro h2
  intro h3
  by_cases h : p = 7
  · exact hA p h1 h2 h3 h
  · exact hB p h1 h2 h3 h
end OMA.R_Arxiv_2501_03234_conjecture_4_1_R1_H1_R1
