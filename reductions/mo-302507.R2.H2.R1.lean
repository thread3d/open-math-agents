import OMAReductions.R_mo_302507_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_mo_302507_R2_H2_R1

def H1 : Prop := ∀ m : ℕ, 16384 < m → m % 4 ≠ 0 → m % 8 ≠ 7 → m = 16385 → ∃ a b c : ℕ, m = a ^ 2 + b ^ 2 + c ^ 2
def H2 : Prop := ∀ m : ℕ, 16384 < m → m % 4 ≠ 0 → m % 8 ≠ 7 → m ≠ 16385 → ∃ a b c : ℕ, m = a ^ 2 + b ^ 2 + c ^ 2
theorem main : H1 → H2 → OMA.R_mo_302507_R2.H2 := by
  intro hA hB m
  intro h1
  intro h2
  intro h3
  by_cases h : m = 16385
  · exact hA m h1 h2 h3 h
  · exact hB m h1 h2 h3 h
end OMA.R_mo_302507_R2_H2_R1
