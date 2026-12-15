import OMAReductions.R_mo_112469_R1
import Mathlib

open OMA.S_mo_112469 Set

/-! Split at the least admissible value. -/

namespace OMA.R_mo_112469_R1_H1_R1

def H1 : Prop := ∀ (m : ℕ), 0 < m → m = 1 → ∀ σ : Equiv.Perm (Fin m), ∃ h ∈ classTranspositionGroup, ∀ (i : Fin m) (k : ℤ), h ((i.val : ℤ)+k*m) = ((σ i).val : ℤ)+k*m
def H2 : Prop := ∀ (m : ℕ), 0 < m → m ≠ 1 → ∀ σ : Equiv.Perm (Fin m), ∃ h ∈ classTranspositionGroup, ∀ (i : Fin m) (k : ℤ), h ((i.val : ℤ)+k*m) = ((σ i).val : ℤ)+k*m
theorem main : H1 → H2 → OMA.R_mo_112469_R1.H1 := by
  intro hA hB m
  intro h1
  by_cases h : m = 1
  · exact hA m h1 h
  · exact hB m h1 h
end OMA.R_mo_112469_R1_H1_R1
