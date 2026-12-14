import OMAReductions.R_Kurepa_kurepa_conjecture_variants_prime_R1
import Mathlib

open Kurepa

/-! Split at the least admissible value. -/

namespace OMA.R_Kurepa_kurepa_conjecture_variants_prime_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 2 < n → n ≤ 50000 → n = 3 → left_factorial n % n ≠ 0
def H2 : Prop := ∀ n : ℕ, 2 < n → n ≤ 50000 → n ≠ 3 → left_factorial n % n ≠ 0
theorem main : H1 → H2 → OMA.R_Kurepa_kurepa_conjecture_variants_prime_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 3
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_Kurepa_kurepa_conjecture_variants_prime_R1_H1_R1
