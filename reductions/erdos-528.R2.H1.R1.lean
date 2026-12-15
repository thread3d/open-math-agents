import OMAReductions.R_erdos_528_R2
import Mathlib

open OMA.S_erdos_528 Filter Asymptotics
open scoped Topology

/-! Split at the least admissible value. -/

namespace OMA.R_erdos_528_R2_H1_R1

def H1 : Prop := ∀ k : ℕ, 1 ≤ k → k = 1 → (∀ m n : ℕ, f (m + n) k ≤ f m k * f n k) ∧ (∀ n : ℕ, k ^ n ≤ f n k) ∧ (∀ n : ℕ, f (n + 1) k ≤ 2 * k * (2 * k - 1) ^ n)
def H2 : Prop := ∀ k : ℕ, 1 ≤ k → k ≠ 1 → (∀ m n : ℕ, f (m + n) k ≤ f m k * f n k) ∧ (∀ n : ℕ, k ^ n ≤ f n k) ∧ (∀ n : ℕ, f (n + 1) k ≤ 2 * k * (2 * k - 1) ^ n)
theorem main : H1 → H2 → OMA.R_erdos_528_R2.H1 := by
  intro hA hB k
  intro h1
  by_cases h : k = 1
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_erdos_528_R2_H1_R1
