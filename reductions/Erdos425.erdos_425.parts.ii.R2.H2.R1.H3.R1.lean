import OMAReductions.R_Erdos425_erdos_425_parts_ii_R2_H2_R1
import Mathlib

open Erdos425
open Finset
open Filter

namespace OMA.R_Erdos425_erdos_425_parts_ii_R2_H2_R1_H3_R1

def H1 : Prop := ∀ r : ℕ, 4 ≤ r → r = 4 → ∀ i : Fin 6, ∃ C : ℝ, 0 < C ∧ Erdos425.H2Transfer.QΩ r (i.val + 2) C
def H2 : Prop := ∀ r : ℕ, 4 ≤ r → r ≠ 4 → ∀ i : Fin 6, ∃ C : ℝ, 0 < C ∧ Erdos425.H2Transfer.QΩ r (i.val + 2) C
theorem main : H1 → H2 → OMA.R_Erdos425_erdos_425_parts_ii_R2_H2_R1.H3 := by
  intro hA hB r hr
  by_cases h : r = 4
  · exact hA r hr h
  · exact hB r hr h
end OMA.R_Erdos425_erdos_425_parts_ii_R2_H2_R1_H3_R1
