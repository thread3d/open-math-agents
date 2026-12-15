import OMAReductions.R_Erdos820_erdos_820_variants_erdos_lower_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_Erdos820_erdos_820_variants_erdos_lower_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 1 ≤ n → n = 1 → (∏ p ∈ (Finset.range (n + 2)).filter (fun p => p.Prime ∧ (p - 1) ∣ n), p) < Erdos820.H n ^ 2
def H2 : Prop := ∀ n : ℕ, 1 ≤ n → n ≠ 1 → (∏ p ∈ (Finset.range (n + 2)).filter (fun p => p.Prime ∧ (p - 1) ∣ n), p) < Erdos820.H n ^ 2
theorem main : H1 → H2 → OMA.R_Erdos820_erdos_820_variants_erdos_lower_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_Erdos820_erdos_820_variants_erdos_lower_R1_H2_R1
