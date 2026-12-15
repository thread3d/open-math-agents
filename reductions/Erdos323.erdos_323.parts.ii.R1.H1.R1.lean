import OMAReductions.R_Erdos323_erdos_323_parts_ii_R1
import Mathlib

open Filter Asymptotics

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos323_erdos_323_parts_ii_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 2 < k → k = 3 → (fun (x : ℕ) ↦ (x : ℝ) ^ ((2 : ℝ) / (k : ℝ))) =O[atTop] (fun (x : ℕ) ↦ (Erdos323.f k 2 x : ℝ))
def H2 : Prop := ∀ k : ℕ, 2 < k → k ≠ 3 → (fun (x : ℕ) ↦ (x : ℝ) ^ ((2 : ℝ) / (k : ℝ))) =O[atTop] (fun (x : ℕ) ↦ (Erdos323.f k 2 x : ℝ))
theorem main : H1 → H2 → OMA.R_Erdos323_erdos_323_parts_ii_R1.H1 := by
  intro hA hB k
  intro h1
  by_cases h : k = 3
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_Erdos323_erdos_323_parts_ii_R1_H1_R1
