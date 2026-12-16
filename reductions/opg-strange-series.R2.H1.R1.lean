import OMAReductions.R_opg_strange_series_R2
import Mathlib

open OMA.S_opg_strange_series

/-! Split at the least admissible value. -/

namespace OMA.R_opg_strange_series_R2_H1_R1

def H1 : Prop := ∀ n : ℕ, 2 ≤ n → (n % 32 = 7 ∨ n % 32 = 15 ∨ n % 32 = 19) → n = 2 → ∃ k : ℕ, f^[k] n < n
def H2 : Prop := ∀ n : ℕ, 2 ≤ n → (n % 32 = 7 ∨ n % 32 = 15 ∨ n % 32 = 19) → n ≠ 2 → ∃ k : ℕ, f^[k] n < n
theorem main : H1 → H2 → OMA.R_opg_strange_series_R2.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 2
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_opg_strange_series_R2_H1_R1
