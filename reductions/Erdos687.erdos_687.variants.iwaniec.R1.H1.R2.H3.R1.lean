import OMAReductions.R_Erdos687_erdos_687_variants_iwaniec_R1_H1_R2
import Mathlib

open Real Finset Filter

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos687_erdos_687_variants_iwaniec_R1_H1_R2_H3_R1

def H1 : Prop := ∀ x : ℕ, 64 ≤ x → x = 64 → (x : ℝ) / Real.log x ≤ 4 * (Nat.primeCounting x : ℝ)
def H2 : Prop := ∀ x : ℕ, 64 ≤ x → x ≠ 64 → (x : ℝ) / Real.log x ≤ 4 * (Nat.primeCounting x : ℝ)
theorem main : H1 → H2 → OMA.R_Erdos687_erdos_687_variants_iwaniec_R1_H1_R2.H3 := by
  intro hA hB x
  intro h1
  by_cases h : x = 64
  · exact hA x h1 h
  · exact hB x h1 h
end OMA.R_Erdos687_erdos_687_variants_iwaniec_R1_H1_R2_H3_R1
