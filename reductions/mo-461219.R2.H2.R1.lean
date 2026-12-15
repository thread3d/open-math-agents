import OMAReductions.R_mo_461219_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_mo_461219_R2_H2_R1

def H1 : Prop := ∀ n : ℕ, 1 < n → ¬ n.Prime → (¬ ∃ q k : ℕ, q.Prime ∧ 2 ≤ k ∧ n=q^k) → (Nat.totient (2 * n^2) ∣ ∑ d ∈ (4*n^2-1).divisors, d) → n = 2 → (2*n-1).Prime
def H2 : Prop := ∀ n : ℕ, 1 < n → ¬ n.Prime → (¬ ∃ q k : ℕ, q.Prime ∧ 2 ≤ k ∧ n=q^k) → (Nat.totient (2 * n^2) ∣ ∑ d ∈ (4*n^2-1).divisors, d) → n ≠ 2 → (2*n-1).Prime
theorem main : H1 → H2 → OMA.R_mo_461219_R2.H2 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  intro h4
  by_cases h : n = 2
  · exact hA n h1 h2 h3 h4 h
  · exact hB n h1 h2 h3 h4 h
end OMA.R_mo_461219_R2_H2_R1
