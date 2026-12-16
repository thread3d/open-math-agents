import OMAReductions.R_Erdos828_erdos_828_variants_lehmer_conjecture_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_Erdos828_erdos_828_variants_lehmer_conjecture_R2_H1_R1

def H1 : Prop := ∀ n : ℕ, 1 < n → ¬ n.Prime → n.primeFactors.card ≤ 7 → n = 2 → ¬ (Nat.totient n ∣ n - 1)
def H2 : Prop := ∀ n : ℕ, 1 < n → ¬ n.Prime → n.primeFactors.card ≤ 7 → n ≠ 2 → ¬ (Nat.totient n ∣ n - 1)
theorem main : H1 → H2 → OMA.R_Erdos828_erdos_828_variants_lehmer_conjecture_R2.H1 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  by_cases h : n = 2
  · exact hA n h1 h2 h3 h
  · exact hB n h1 h2 h3 h
end OMA.R_Erdos828_erdos_828_variants_lehmer_conjecture_R2_H1_R1
