import OMAReductions.R_WieferichPrime_infinite_isWieferichPrimeBase_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_WieferichPrime_infinite_isWieferichPrimeBase_R1_H2_R1_H2_R1

def H1 : Prop := ∀ a : ℕ, 2 ≤ a → ¬ a.Prime → (∀ b d : ℕ, 2 ≤ b → 2 ≤ d → a ≠ b^d) → a = 2 → ∀ m : ℕ, ∃ N : ℕ, m ≤ ({p : ℕ | IsWieferichPrimeBase a p} ∩ Set.Iio N).ncard
def H2 : Prop := ∀ a : ℕ, 2 ≤ a → ¬ a.Prime → (∀ b d : ℕ, 2 ≤ b → 2 ≤ d → a ≠ b^d) → a ≠ 2 → ∀ m : ℕ, ∃ N : ℕ, m ≤ ({p : ℕ | IsWieferichPrimeBase a p} ∩ Set.Iio N).ncard
theorem main : H1 → H2 → OMA.R_WieferichPrime_infinite_isWieferichPrimeBase_R1_H2_R1.H2 := by
  intro hA hB a
  intro h1
  intro h2
  intro h3
  by_cases h : a = 2
  · exact hA a h1 h2 h3 h
  · exact hB a h1 h2 h3 h
end OMA.R_WieferichPrime_infinite_isWieferichPrimeBase_R1_H2_R1_H2_R1
