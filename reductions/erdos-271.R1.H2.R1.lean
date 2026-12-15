import OMAReductions.R_erdos_271_R1
import Mathlib

open Filter Asymptotics

/-! Split at the least admissible value. -/

namespace OMA.R_erdos_271_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 2 ≤ n → ∀ a : ℕ → ℕ, OMA.S_erdos_271.IsStanleySeq n a → n = 2 → ((fun k : ℕ => (a k : ℝ)) =Θ[atTop] fun k : ℕ => (k : ℝ) ^ Real.logb 2 3) ∨ ((fun k : ℕ => (a k : ℝ)) =Θ[atTop] fun k : ℕ => (k : ℝ) ^ 2 / Real.log k)
def H2 : Prop := ∀ n : ℕ, 2 ≤ n → ∀ a : ℕ → ℕ, OMA.S_erdos_271.IsStanleySeq n a → n ≠ 2 → ((fun k : ℕ => (a k : ℝ)) =Θ[atTop] fun k : ℕ => (k : ℝ) ^ Real.logb 2 3) ∨ ((fun k : ℕ => (a k : ℝ)) =Θ[atTop] fun k : ℕ => (k : ℝ) ^ 2 / Real.log k)
theorem main : H1 → H2 → OMA.R_erdos_271_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  by_cases h : n = 2
  · exact hA n h1 h2 h3 h
  · exact hB n h1 h2 h3 h
end OMA.R_erdos_271_R1_H2_R1
