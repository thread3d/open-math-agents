import OMAReductions.R_Erdos985_erdos_985_R1_H2_R1_H1_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_Erdos985_erdos_985_R1_H2_R1_H1_R1_H2_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 47000000 ≤ p → p < 10^8 → (p-1).primeFactors.card = 3 → p = 47000000 → ∃ q : ℕ, q.Prime ∧ q < p ∧ ∀ s ∈ (p-1).primeFactors, q^((p-1)/s) % p ≠ 1
def H2 : Prop := ∀ p : ℕ, p.Prime → 47000000 ≤ p → p < 10^8 → (p-1).primeFactors.card = 3 → p ≠ 47000000 → ∃ q : ℕ, q.Prime ∧ q < p ∧ ∀ s ∈ (p-1).primeFactors, q^((p-1)/s) % p ≠ 1
theorem main : H1 → H2 → OMA.R_Erdos985_erdos_985_R1_H2_R1_H1_R1.H2 := by
  intro hA hB p
  intro h1
  intro h2
  intro h3
  intro h4
  by_cases h : p = 47000000
  · exact hA p h1 h2 h3 h4 h
  · exact hB p h1 h2 h3 h4 h
end OMA.R_Erdos985_erdos_985_R1_H2_R1_H1_R1_H2_R1
