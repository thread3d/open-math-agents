import OMAReductions.R_HardyLittlewood_second_hardy_littlewood_conjecture_R2_H2_R1
import Mathlib

open scoped Nat.Prime

/-! Split at the least admissible value. -/

namespace OMA.R_HardyLittlewood_second_hardy_littlewood_conjecture_R2_H2_R1_H1_R1

def H1 : Prop := ∀ x : ℕ, 138 < x → x = 139 → π (x + 69) ≤ π x + π 69
def H2 : Prop := ∀ x : ℕ, 138 < x → x ≠ 139 → π (x + 69) ≤ π x + π 69
theorem main : H1 → H2 → OMA.R_HardyLittlewood_second_hardy_littlewood_conjecture_R2_H2_R1.H1 := by
  intro hA hB x
  intro h1
  by_cases h : x = 139
  · exact hA x h1 h
  · exact hB x h1 h
end OMA.R_HardyLittlewood_second_hardy_littlewood_conjecture_R2_H2_R1_H1_R1
