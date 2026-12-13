import OMAReductions.R_OeisA401006_eventually_prime_R1_H1_R1
import Mathlib

open OeisA401006 Function

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA401006_eventually_prime_R1_H1_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 2≤n → n = 2 → ∃ t≤5, ((a^[t]) n).Prime ∨ ((a^[t]) n).Coprime 30
def H2 : Prop := ∀ n : ℕ, 2≤n → n ≠ 2 → ∃ t≤5, ((a^[t]) n).Prime ∨ ((a^[t]) n).Coprime 30
theorem main : H1 → H2 → OMA.R_OeisA401006_eventually_prime_R1_H1_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 2
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_OeisA401006_eventually_prime_R1_H1_R1_H1_R1
