import OMAReductions.R_oeis_a387471_R1
import Mathlib

open OMA.S_oeis_a387471

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a387471_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 1 ≤ n → n = 1 → Set.ncard {t : Fin (2*n-1) × Fin (2*n-1) × Fin (2*n-1) | ratio (2*n-1) t.1 * ratio (2*n-1) t.2.1 * ratio (2*n-1) t.2.2 = 1 ∧ ¬ (t.1.val+1 = n ∨ t.2.1.val+1 = n ∨ t.2.2.val+1 = n) ∧ (n ∣ 10*(t.1.val+1) ∧ n ∣ 10*(t.2.1.val+1) ∧ n ∣ 10*(t.2.2.val+1))} = if 5 ∣ n then 12 else 0
def H2 : Prop := ∀ n : ℕ, 1 ≤ n → n ≠ 1 → Set.ncard {t : Fin (2*n-1) × Fin (2*n-1) × Fin (2*n-1) | ratio (2*n-1) t.1 * ratio (2*n-1) t.2.1 * ratio (2*n-1) t.2.2 = 1 ∧ ¬ (t.1.val+1 = n ∨ t.2.1.val+1 = n ∨ t.2.2.val+1 = n) ∧ (n ∣ 10*(t.1.val+1) ∧ n ∣ 10*(t.2.1.val+1) ∧ n ∣ 10*(t.2.2.val+1))} = if 5 ∣ n then 12 else 0
theorem main : H1 → H2 → OMA.R_oeis_a387471_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a387471_R1_H2_R1
