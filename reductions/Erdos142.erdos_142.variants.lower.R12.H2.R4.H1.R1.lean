import OMAReductions.R_Erdos142_erdos_142_variants_lower_R12_H2_R4
import Mathlib

open Asymptotics Erdos142 Filter Real
open scoped Classical Topology BigOperators

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos142_erdos_142_variants_lower_R12_H2_R4_H1_R1

def H1 : Prop := ∀ k : ℕ, 4 ≤ k → ¬ Nat.Prime k → k = 4 → k = 4 ∨ ∃ m : ℕ, 3 ≤ m ∧ k ≤ 2 ^ m ∧ ¬ Nat.Prime (2 ^ m)
def H2 : Prop := ∀ k : ℕ, 4 ≤ k → ¬ Nat.Prime k → k ≠ 4 → k = 4 ∨ ∃ m : ℕ, 3 ≤ m ∧ k ≤ 2 ^ m ∧ ¬ Nat.Prime (2 ^ m)
theorem main : H1 → H2 → OMA.R_Erdos142_erdos_142_variants_lower_R12_H2_R4.H1 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 4
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_Erdos142_erdos_142_variants_lower_R12_H2_R4_H1_R1
