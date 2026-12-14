import OMAReductions.R_Erdos977_erdos_977_variants_stewart_R1
import Mathlib

open Real Filter

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos977_erdos_977_variants_stewart_R1_H3_R1

def H1 : Prop := ∀ n : ℕ, 1 ≤ n → n = 1 → n ≤ n.totient * (Nat.log 2 n + 1)
def H2 : Prop := ∀ n : ℕ, 1 ≤ n → n ≠ 1 → n ≤ n.totient * (Nat.log 2 n + 1)
theorem main : H1 → H2 → OMA.R_Erdos977_erdos_977_variants_stewart_R1.H3 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_Erdos977_erdos_977_variants_stewart_R1_H3_R1
