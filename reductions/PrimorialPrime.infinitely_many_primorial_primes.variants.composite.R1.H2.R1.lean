import OMAReductions.R_PrimorialPrime_infinitely_many_primorial_primes_variants_composite_R1
import Mathlib

open scoped BigOperators

/-! Split at the least admissible value. -/

namespace OMA.R_PrimorialPrime_infinitely_many_primorial_primes_variants_composite_R1_H2_R1

def H1 : Prop := ∀ q : ℕ, q.Prime → 5 < q → q = 6 → q < (∏ p ∈ (Finset.range q).filter Nat.Prime, p) - 1
def H2 : Prop := ∀ q : ℕ, q.Prime → 5 < q → q ≠ 6 → q < (∏ p ∈ (Finset.range q).filter Nat.Prime, p) - 1
theorem main : H1 → H2 → OMA.R_PrimorialPrime_infinitely_many_primorial_primes_variants_composite_R1.H2 := by
  intro hA hB q
  intro h1
  intro h2
  by_cases h : q = 6
  · exact hA q h1 h2 h
  · exact hB q h1 h2 h
end OMA.R_PrimorialPrime_infinitely_many_primorial_primes_variants_composite_R1_H2_R1
