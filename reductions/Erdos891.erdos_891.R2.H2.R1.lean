import OMAReductions.R_Erdos891_erdos_891_R2
import Mathlib

open Nat Filter Finset
open scoped ArithmeticFunction.omega

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos891_erdos_891_R2_H2_R1

def H1 : Prop := ∀ k : ℕ, 2 ≤ k → (∀ᶠ n in atTop, ∃ m ∈ Ico n (n + ∏ i ∈ range k, i.nth Nat.Prime), k < ω m) → k = 2 → ∀ᶠ n in atTop, ∃ m ∈ Ico n (n + ∏ i ∈ range (k + 1), i.nth Nat.Prime), k + 1 < ω m
def H2 : Prop := ∀ k : ℕ, 2 ≤ k → (∀ᶠ n in atTop, ∃ m ∈ Ico n (n + ∏ i ∈ range k, i.nth Nat.Prime), k < ω m) → k ≠ 2 → ∀ᶠ n in atTop, ∃ m ∈ Ico n (n + ∏ i ∈ range (k + 1), i.nth Nat.Prime), k + 1 < ω m
theorem main : H1 → H2 → OMA.R_Erdos891_erdos_891_R2.H2 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 2
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_Erdos891_erdos_891_R2_H2_R1
