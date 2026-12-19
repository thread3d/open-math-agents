import OMAReductions.R_mo_347272_R2
import Mathlib

open OMA.S_mo_347272 Filter
open scoped BigOperators

/-! Split at the least admissible value. -/

namespace OMA.R_mo_347272_R2_H2_R1

def H1 : Prop := ∀ k : ℕ, 0 < k → k = 1 → ∀ᶠ n : ℕ in atTop, 2 * Nat.card {A : ZeroOneMat n // 1 < A.1.rank ∧ 2 ^ (n ^ 2 / k) < Nat.card {B : ZeroOneMat n // Similar n A B}} ≤ 2 ^ (n ^ 2)
def H2 : Prop := ∀ k : ℕ, 0 < k → k ≠ 1 → ∀ᶠ n : ℕ in atTop, 2 * Nat.card {A : ZeroOneMat n // 1 < A.1.rank ∧ 2 ^ (n ^ 2 / k) < Nat.card {B : ZeroOneMat n // Similar n A B}} ≤ 2 ^ (n ^ 2)
theorem main : H1 → H2 → OMA.R_mo_347272_R2.H2 := by
  intro hA hB k
  intro h1
  by_cases h : k = 1
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_mo_347272_R2_H2_R1
