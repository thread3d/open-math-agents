import OMAReductions.R_Erdos10_erdos_10_variants_granville_soundararajan_odd_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_Erdos10_erdos_10_variants_granville_soundararajan_odd_R1_H2_R1_H2_R1

def H1 : Prop := ∀ m : ℕ, Odd m → 255 < m → (∀ s : Multiset ℕ, s.card ≤ 4 → (s.map (2 ^ ·)).sum ≠ m - 1) → m = 256 → m ∈ Erdos10.sumPrimeAndTwoPows 3
def H2 : Prop := ∀ m : ℕ, Odd m → 255 < m → (∀ s : Multiset ℕ, s.card ≤ 4 → (s.map (2 ^ ·)).sum ≠ m - 1) → m ≠ 256 → m ∈ Erdos10.sumPrimeAndTwoPows 3
theorem main : H1 → H2 → OMA.R_Erdos10_erdos_10_variants_granville_soundararajan_odd_R1_H2_R1.H2 := by
  intro hA hB m
  intro h1
  intro h2
  intro h3
  by_cases h : m = 256
  · exact hA m h1 h2 h3 h
  · exact hB m h1 h2 h3 h
end OMA.R_Erdos10_erdos_10_variants_granville_soundararajan_odd_R1_H2_R1_H2_R1
