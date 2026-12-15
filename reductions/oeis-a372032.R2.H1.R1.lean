import OMAReductions.R_oeis_a372032_R2
import Mathlib

open OMA.S_oeis_a372032

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a372032_R2_H1_R1

def H1 : Prop := ∀ m : ℕ, 0 < m → m = 1 → ∀ N : ℕ, ∃ q : ℕ, max m N < q ∧ 4 * sInf {j : ℕ | 0 < j ∧ a j ≡ m [MOD q]} < q+m
def H2 : Prop := ∀ m : ℕ, 0 < m → m ≠ 1 → ∀ N : ℕ, ∃ q : ℕ, max m N < q ∧ 4 * sInf {j : ℕ | 0 < j ∧ a j ≡ m [MOD q]} < q+m
theorem main : H1 → H2 → OMA.R_oeis_a372032_R2.H1 := by
  intro hA hB m
  intro h1
  by_cases h : m = 1
  · exact hA m h1 h
  · exact hB m h1 h
end OMA.R_oeis_a372032_R2_H1_R1
