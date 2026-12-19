import OMAReductions.R_Catalan_pillais_conjecture_R3_H1_R1
import Mathlib

open UniqueFactorizationMonoid Finset

/-! Split at the least admissible value. -/

namespace OMA.R_Catalan_pillais_conjecture_R3_H1_R1_H2_R1

def H1 : Prop := ∀ d : ℕ, 0 < d → d = 1 → {u : ℕ | 0 < u ∧ u.Coprime d ∧ ∃ z w : ℕ, z ^ 8 * w ^ 14 ∣ u * (u + d) ∧ (u + d) ^ 7 < (z * w ^ 2) ^ 45}.Finite
def H2 : Prop := ∀ d : ℕ, 0 < d → d ≠ 1 → {u : ℕ | 0 < u ∧ u.Coprime d ∧ ∃ z w : ℕ, z ^ 8 * w ^ 14 ∣ u * (u + d) ∧ (u + d) ^ 7 < (z * w ^ 2) ^ 45}.Finite
theorem main : H1 → H2 → OMA.R_Catalan_pillais_conjecture_R3_H1_R1.H2 := by
  intro hA hB d
  intro h1
  by_cases h : d = 1
  · exact hA d h1 h
  · exact hB d h1 h
end OMA.R_Catalan_pillais_conjecture_R3_H1_R1_H2_R1
