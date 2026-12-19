import OMAReductions.R_oeis_a083876_R1
import Mathlib

open OMA.S_oeis_a083876

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a083876_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 2 ≤ n → n = 2 → (∀ k : ℕ, isCarmichael k → Nat.nth Nat.Prime (n - 1) < k.minFac → 1 < k ∧ ¬ Nat.Prime k ∧ ∀ b : ℕ, 2 ≤ b → b ≤ Nat.nth Nat.Prime (n - 1) → b ^ (k - 1) % k = 1) ∧ (∀ m : ℕ, (1 < m ∧ ¬ Nat.Prime m ∧ ∀ b : ℕ, 2 ≤ b → b ≤ Nat.nth Nat.Prime (n - 1) → b ^ (m - 1) % m = 1) → Nat.nth Nat.Prime (n - 1) < m.minFac)
def H2 : Prop := ∀ n : ℕ, 2 ≤ n → n ≠ 2 → (∀ k : ℕ, isCarmichael k → Nat.nth Nat.Prime (n - 1) < k.minFac → 1 < k ∧ ¬ Nat.Prime k ∧ ∀ b : ℕ, 2 ≤ b → b ≤ Nat.nth Nat.Prime (n - 1) → b ^ (k - 1) % k = 1) ∧ (∀ m : ℕ, (1 < m ∧ ¬ Nat.Prime m ∧ ∀ b : ℕ, 2 ≤ b → b ≤ Nat.nth Nat.Prime (n - 1) → b ^ (m - 1) % m = 1) → Nat.nth Nat.Prime (n - 1) < m.minFac)
theorem main : H1 → H2 → OMA.R_oeis_a083876_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 2
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a083876_R1_H1_R1
