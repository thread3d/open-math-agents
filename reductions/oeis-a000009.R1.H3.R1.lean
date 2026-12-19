import OMAReductions.R_oeis_a000009_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a000009_R1_H3_R1

def H1 : Prop := ∀ n : ℕ, 7 < n → n = 8 → (¬ OMA.S_oeis_a000009.strictPartitionCount n ∣ OMA.S_oeis_a000009.partitionCount n) ∧ (¬ OMA.S_oeis_a000009.strictPartitionCount n ∣ OMA.S_oeis_a000009.partitionCount n - 1) ∧ (¬ OMA.S_oeis_a000009.strictPartitionCount n ∣ OMA.S_oeis_a000009.partitionCount n + 1)
def H2 : Prop := ∀ n : ℕ, 7 < n → n ≠ 8 → (¬ OMA.S_oeis_a000009.strictPartitionCount n ∣ OMA.S_oeis_a000009.partitionCount n) ∧ (¬ OMA.S_oeis_a000009.strictPartitionCount n ∣ OMA.S_oeis_a000009.partitionCount n - 1) ∧ (¬ OMA.S_oeis_a000009.strictPartitionCount n ∣ OMA.S_oeis_a000009.partitionCount n + 1)
theorem main : H1 → H2 → OMA.R_oeis_a000009_R1.H3 := by
  intro hA hB n
  intro h1
  by_cases h : n = 8
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a000009_R1_H3_R1
