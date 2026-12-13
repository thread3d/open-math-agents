import OMAReductions.R_Erdos950_erdos_950_variants_weaker_pi_R2
import Mathlib

open Filter
open scoped Asymptotics Nat.Prime

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos950_erdos_950_variants_weaker_pi_R2_H2_R1

def H1 : Prop := ∀ j : ℕ, 0 < j → j = 1 → ∀ᶠ x in atTop, ∃ y < x, j * π x < j * π y + π (x - y)
def H2 : Prop := ∀ j : ℕ, 0 < j → j ≠ 1 → ∀ᶠ x in atTop, ∃ y < x, j * π x < j * π y + π (x - y)
theorem main : H1 → H2 → OMA.R_Erdos950_erdos_950_variants_weaker_pi_R2.H2 := by
  intro hA hB j
  intro h1
  by_cases h : j = 1
  · exact hA j h1 h
  · exact hB j h1 h
end OMA.R_Erdos950_erdos_950_variants_weaker_pi_R2_H2_R1
