import OMAReductions.R_Erdos820_erdos_820_variants_erdos_lower_R2
import Mathlib

open ArithmeticFunction hiding log
open Filter Real

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos820_erdos_820_variants_erdos_lower_R2_H2_R1

def H1 : Prop := ∀ m : ℕ, 0 < m → m = 1 → m ∣ 2 * carmichael m * ∏ p ∈ m.primeFactors, p
def H2 : Prop := ∀ m : ℕ, 0 < m → m ≠ 1 → m ∣ 2 * carmichael m * ∏ p ∈ m.primeFactors, p
theorem main : H1 → H2 → OMA.R_Erdos820_erdos_820_variants_erdos_lower_R2.H2 := by
  intro hA hB m
  intro h1
  by_cases h : m = 1
  · exact hA m h1 h
  · exact hB m h1 h
end OMA.R_Erdos820_erdos_820_variants_erdos_lower_R2_H2_R1
