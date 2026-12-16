import OMAReductions.R_Erdos10_erdos_10_variants_granville_soundararajan_odd_R1_H1_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_Erdos10_erdos_10_variants_granville_soundararajan_odd_R1_H1_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, Odd n → 1<n → n≤16777217 → n = 2 → n ∈ Erdos10.sumPrimeAndTwoPows 2
def H2 : Prop := ∀ n : ℕ, Odd n → 1<n → n≤16777217 → n ≠ 2 → n ∈ Erdos10.sumPrimeAndTwoPows 2
theorem main : H1 → H2 → OMA.R_Erdos10_erdos_10_variants_granville_soundararajan_odd_R1_H1_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  by_cases h : n = 2
  · exact hA n h1 h2 h3 h
  · exact hB n h1 h2 h3 h
end OMA.R_Erdos10_erdos_10_variants_granville_soundararajan_odd_R1_H1_R1_H1_R1
