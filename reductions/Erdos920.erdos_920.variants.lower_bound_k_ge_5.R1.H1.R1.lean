import OMAReductions.R_Erdos920_erdos_920_variants_lower_bound_k_ge_5_R1
import Mathlib

open Filter Asymptotics SimpleGraph

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos920_erdos_920_variants_lower_bound_k_ge_5_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 5≤k → k = 5 → ∃ a : ℕ, ∃ C : ℝ, 0<a ∧ 0<C ∧ ∀ᶠ m : ℕ in atTop, C*(m:ℝ)^(k-1)/(Real.log m)^a ≤ (SimpleGraph.classicalRamsey k m : ℝ)
def H2 : Prop := ∀ k : ℕ, 5≤k → k ≠ 5 → ∃ a : ℕ, ∃ C : ℝ, 0<a ∧ 0<C ∧ ∀ᶠ m : ℕ in atTop, C*(m:ℝ)^(k-1)/(Real.log m)^a ≤ (SimpleGraph.classicalRamsey k m : ℝ)
theorem main : H1 → H2 → OMA.R_Erdos920_erdos_920_variants_lower_bound_k_ge_5_R1.H1 := by
  intro hA hB k
  intro h1
  by_cases h : k = 5
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_Erdos920_erdos_920_variants_lower_bound_k_ge_5_R1_H1_R1
