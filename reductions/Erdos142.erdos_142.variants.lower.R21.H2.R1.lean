import OMAReductions.R_Erdos142_erdos_142_variants_lower_R21
import Mathlib

open Asymptotics Erdos142 Filter Real
open scoped Topology

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos142_erdos_142_variants_lower_R21_H2_R1

def H1 : Prop := ∀ k : ℕ, 4 ≤ k → k = 4 → ∃ c : ℝ, 0 < c ∧ ∀ᶠ N : ℕ in atTop, (r k N : ℝ) ≤ c * (r 3 N : ℝ)
def H2 : Prop := ∀ k : ℕ, 4 ≤ k → k ≠ 4 → ∃ c : ℝ, 0 < c ∧ ∀ᶠ N : ℕ in atTop, (r k N : ℝ) ≤ c * (r 3 N : ℝ)
theorem main : H1 → H2 → OMA.R_Erdos142_erdos_142_variants_lower_R21.H2 := by
  intro hA hB k
  intro h1
  by_cases h : k = 4
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_Erdos142_erdos_142_variants_lower_R21_H2_R1
