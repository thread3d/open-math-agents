import OMAReductions.R_Erdos955_erdos_955_variants_troupe_unusually_many_prime_factors_R1
import Mathlib

open Filter Topology

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos955_erdos_955_variants_troupe_unusually_many_prime_factors_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 2 ≤ n → ¬ n.Prime → n = 2 → n ≤ Erdos955.s n ^ 2
def H2 : Prop := ∀ n : ℕ, 2 ≤ n → ¬ n.Prime → n ≠ 2 → n ≤ Erdos955.s n ^ 2
theorem main : H1 → H2 → OMA.R_Erdos955_erdos_955_variants_troupe_unusually_many_prime_factors_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 2
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_Erdos955_erdos_955_variants_troupe_unusually_many_prime_factors_R1_H2_R1
