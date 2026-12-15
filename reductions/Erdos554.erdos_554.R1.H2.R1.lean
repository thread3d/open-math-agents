import OMAReductions.R_Erdos554_erdos_554_R1
import Mathlib

open Filter
open scoped Topology
open Filter SimpleGraph

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos554_erdos_554_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 4 ≤ n → n = 4 → ∀ᶠ k : ℕ in atTop, (multicolourGraphRamsey k (cycleGraph (2 * n + 1)) : ℝ) ≤ (4 * (n : ℝ)) ^ k * (k : ℝ) ^ ((k : ℝ) / n)
def H2 : Prop := ∀ n : ℕ, 4 ≤ n → n ≠ 4 → ∀ᶠ k : ℕ in atTop, (multicolourGraphRamsey k (cycleGraph (2 * n + 1)) : ℝ) ≤ (4 * (n : ℝ)) ^ k * (k : ℝ) ^ ((k : ℝ) / n)
theorem main : H1 → H2 → OMA.R_Erdos554_erdos_554_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 4
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_Erdos554_erdos_554_R1_H2_R1
