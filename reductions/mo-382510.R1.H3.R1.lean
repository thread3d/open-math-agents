import OMAReductions.R_mo_382510_R1
import Mathlib

open OMA.S_mo_382510 (Word firstColor differential homologyDimension)
open Filter
open scoped Topology Classical

/-! Split at the least admissible value. -/

namespace OMA.R_mo_382510_R1_H3_R1

def H1 : Prop := ∀ n : ℕ, 0 < n → n = 1 → (Fintype.card {u : Word n // ¬ ∃ (i : Fin n) (hi : i.val + 1 < n), firstColor (u i) ↔ firstColor (u ⟨i.val + 1, hi⟩)} = if n % 2 = 0 then 2 * 8 ^ (n / 2) else 6 * 8 ^ (n / 2))
def H2 : Prop := ∀ n : ℕ, 0 < n → n ≠ 1 → (Fintype.card {u : Word n // ¬ ∃ (i : Fin n) (hi : i.val + 1 < n), firstColor (u i) ↔ firstColor (u ⟨i.val + 1, hi⟩)} = if n % 2 = 0 then 2 * 8 ^ (n / 2) else 6 * 8 ^ (n / 2))
theorem main : H1 → H2 → OMA.R_mo_382510_R1.H3 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_mo_382510_R1_H3_R1
