import OMAReductions.R_oeis_a163511_R1
import Mathlib

open OMA.S_oeis_a163511 Relation

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a163511_R1_H3_R1

def H1 : Prop := ∀ n : ℕ, 0 < n → n = 1 → ¬ ReflTransGen (fun u v : ℕ => v = 2 * u + 1 ∨ v = 32 * u) 16 (n ^ 5)
def H2 : Prop := ∀ n : ℕ, 0 < n → n ≠ 1 → ¬ ReflTransGen (fun u v : ℕ => v = 2 * u + 1 ∨ v = 32 * u) 16 (n ^ 5)
theorem main : H1 → H2 → OMA.R_oeis_a163511_R1.H3 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a163511_R1_H3_R1
