import OMAReductions.R_oeis_a284760_R1_H4_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a284760_R1_H4_R1_H1_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 5 ≤ p → ¬ p ^ 2 ∣ ∑ i ∈ Finset.Ico 1 p, i ^ (p - 3) → p = 5 → (∑ i ∈ Finset.Ico 1 p, i ^ (p - 2)) % p ^ 4 ≠ 0
def H2 : Prop := ∀ p : ℕ, p.Prime → 5 ≤ p → ¬ p ^ 2 ∣ ∑ i ∈ Finset.Ico 1 p, i ^ (p - 3) → p ≠ 5 → (∑ i ∈ Finset.Ico 1 p, i ^ (p - 2)) % p ^ 4 ≠ 0
theorem main : H1 → H2 → OMA.R_oeis_a284760_R1_H4_R1.H1 := by
  intro hA hB p
  intro h1
  intro h2
  intro h3
  by_cases h : p = 5
  · exact hA p h1 h2 h3 h
  · exact hB p h1 h2 h3 h
end OMA.R_oeis_a284760_R1_H4_R1_H1_R1
