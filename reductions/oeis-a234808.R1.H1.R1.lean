import OMAReductions.R_oeis_a234808_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a234808_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, (0 < n ∧ ¬ ∃ k : ℕ, 0 < k ∧ k < n ∧ (k + Nat.totient (n - k)).Prime ∧ (2 * n - (k + Nat.totient (n - k))).Prime) → n = 1 → (n = 1 ∨ n = 8)
def H2 : Prop := ∀ n : ℕ, (0 < n ∧ ¬ ∃ k : ℕ, 0 < k ∧ k < n ∧ (k + Nat.totient (n - k)).Prime ∧ (2 * n - (k + Nat.totient (n - k))).Prime) → n ≠ 1 → (n = 1 ∨ n = 8)
theorem main : H1 → H2 → OMA.R_oeis_a234808_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a234808_R1_H1_R1
