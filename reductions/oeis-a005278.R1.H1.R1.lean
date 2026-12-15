import OMAReductions.R_oeis_a005278_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a005278_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, Odd k → 1 < k → ¬ k.Prime → k ≤ 10000 → k = 2 → ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p < q ∧ p + q = k + 1
def H2 : Prop := ∀ k : ℕ, Odd k → 1 < k → ¬ k.Prime → k ≤ 10000 → k ≠ 2 → ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p < q ∧ p + q = k + 1
theorem main : H1 → H2 → OMA.R_oeis_a005278_R1.H1 := by
  intro hA hB k
  intro h1
  intro h2
  intro h3
  intro h4
  by_cases h : k = 2
  · exact hA k h1 h2 h3 h4 h
  · exact hB k h1 h2 h3 h4 h
end OMA.R_oeis_a005278_R1_H1_R1
