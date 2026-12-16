import OMAReductions.R_Fermat_fermat_number_are_composite_R1_H2_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_Fermat_fermat_number_are_composite_R1_H2_R2_H3_R1

def H1 : Prop := ∀ n : ℕ, 33 ≤ n → (∀ k : ℕ, 0 < k → k ≤ 2 ^ 32 → ¬ (k * 2 ^ (n + 2) + 1) ∣ n.fermatNumber) → n = 33 → (3 : ZMod n.fermatNumber) ^ ((n.fermatNumber - 1) / 2) ≠ -1
def H2 : Prop := ∀ n : ℕ, 33 ≤ n → (∀ k : ℕ, 0 < k → k ≤ 2 ^ 32 → ¬ (k * 2 ^ (n + 2) + 1) ∣ n.fermatNumber) → n ≠ 33 → (3 : ZMod n.fermatNumber) ^ ((n.fermatNumber - 1) / 2) ≠ -1
theorem main : H1 → H2 → OMA.R_Fermat_fermat_number_are_composite_R1_H2_R2.H3 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 33
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_Fermat_fermat_number_are_composite_R1_H2_R2_H3_R1
