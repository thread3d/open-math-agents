import OMAReductions.R_oeis_a282161_R1_H2_R1
import Mathlib

open OMA.S_oeis_a282161

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a282161_R1_H2_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 0 < n → ¬16 ∣ n → (¬ ∃ r s t : ℕ, r^2+s^2+t^2=n) → n = 1 → (0 < a n ∧ (n ∉ ({1,23,28,79,119,191,223,263,463,703,860,1052} : Finset ℕ) → 1 < a n))
def H2 : Prop := ∀ n : ℕ, 0 < n → ¬16 ∣ n → (¬ ∃ r s t : ℕ, r^2+s^2+t^2=n) → n ≠ 1 → (0 < a n ∧ (n ∉ ({1,23,28,79,119,191,223,263,463,703,860,1052} : Finset ℕ) → 1 < a n))
theorem main : H1 → H2 → OMA.R_oeis_a282161_R1_H2_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  by_cases h : n = 1
  · exact hA n h1 h2 h3 h
  · exact hB n h1 h2 h3 h
end OMA.R_oeis_a282161_R1_H2_R1_H1_R1
