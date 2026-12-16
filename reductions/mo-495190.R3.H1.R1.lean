import OMAReductions.R_mo_495190_R3
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_mo_495190_R3_H1_R1

def H1 : Prop := ∀ k : ℕ, 0 < k → k = 1 → 2 < 3 ^ k ∧ orderOf (2 : ZMod (3 ^ k)) = Nat.totient (3 ^ k) ∧ 5 < 2 * 3 ^ k ∧ orderOf (5 : ZMod (2 * 3 ^ k)) = Nat.totient (2 * 3 ^ k)
def H2 : Prop := ∀ k : ℕ, 0 < k → k ≠ 1 → 2 < 3 ^ k ∧ orderOf (2 : ZMod (3 ^ k)) = Nat.totient (3 ^ k) ∧ 5 < 2 * 3 ^ k ∧ orderOf (5 : ZMod (2 * 3 ^ k)) = Nat.totient (2 * 3 ^ k)
theorem main : H1 → H2 → OMA.R_mo_495190_R3.H1 := by
  intro hA hB k
  intro h1
  by_cases h : k = 1
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_mo_495190_R3_H1_R1
