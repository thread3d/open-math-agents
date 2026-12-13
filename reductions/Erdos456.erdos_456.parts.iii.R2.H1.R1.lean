import OMAReductions.R_Erdos456_erdos_456_parts_iii_R2
import Mathlib

open Erdos456

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos456_erdos_456_parts_iii_R2_H1_R1

def H1 : Prop := ∀ q : ℕ, q.Prime → 3 ≤ q → q = 3 → m (q - 1) = q
def H2 : Prop := ∀ q : ℕ, q.Prime → 3 ≤ q → q ≠ 3 → m (q - 1) = q
theorem main : H1 → H2 → OMA.R_Erdos456_erdos_456_parts_iii_R2.H1 := by
  intro hA hB q
  intro h1
  intro h2
  by_cases h : q = 3
  · exact hA q h1 h2 h
  · exact hB q h1 h2 h
end OMA.R_Erdos456_erdos_456_parts_iii_R2_H1_R1
