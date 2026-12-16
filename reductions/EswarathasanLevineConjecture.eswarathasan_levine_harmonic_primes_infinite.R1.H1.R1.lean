import OMAReductions.R_EswarathasanLevineConjecture_eswarathasan_levine_harmonic_primes_infinite_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_EswarathasanLevineConjecture_eswarathasan_levine_harmonic_primes_infinite_R1_H1_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 5 ≤ p → p = 5 → ({p - 1, p ^ 2 - p, p ^ 2 - 1} : Set ℕ) ⊆ EswarathasanLevineConjecture.harmonicNumDivisibleSet p
def H2 : Prop := ∀ p : ℕ, p.Prime → 5 ≤ p → p ≠ 5 → ({p - 1, p ^ 2 - p, p ^ 2 - 1} : Set ℕ) ⊆ EswarathasanLevineConjecture.harmonicNumDivisibleSet p
theorem main : H1 → H2 → OMA.R_EswarathasanLevineConjecture_eswarathasan_levine_harmonic_primes_infinite_R1.H1 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 5
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_EswarathasanLevineConjecture_eswarathasan_levine_harmonic_primes_infinite_R1_H1_R1
