import OMAReductions.R_Erdos1162_erdos_1162_variants_roney_dougal_tracey_R1_H2_R2_H2_R1_H2_R1_H1_R1
import Mathlib

open Subgroup
open OMA.Erdos1162SolvableGeneration

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1162_erdos_1162_variants_roney_dougal_tracey_R1_H2_R2_H2_R1_H2_R1_H1_R1_H1_R1

def H1 : Prop := ∀ d : ℕ, 3 ≤ d → d = 3 → ∃ (P : Sylow 3 (alternatingGroup (Fin d))) (x : alternatingGroup (Fin d)), (P : Subgroup (alternatingGroup (Fin d))) ⊔ (P : Subgroup (alternatingGroup (Fin d))).map (MulAut.conj x).toMonoidHom = ⊤
def H2 : Prop := ∀ d : ℕ, 3 ≤ d → d ≠ 3 → ∃ (P : Sylow 3 (alternatingGroup (Fin d))) (x : alternatingGroup (Fin d)), (P : Subgroup (alternatingGroup (Fin d))) ⊔ (P : Subgroup (alternatingGroup (Fin d))).map (MulAut.conj x).toMonoidHom = ⊤
theorem main : H1 → H2 → OMA.R_Erdos1162_erdos_1162_variants_roney_dougal_tracey_R1_H2_R2_H2_R1_H2_R1_H1_R1.H1 := by
  intro hA hB d
  intro h1
  by_cases h : d = 3
  · exact hA d h1 h
  · exact hB d h1 h
end OMA.R_Erdos1162_erdos_1162_variants_roney_dougal_tracey_R1_H2_R2_H2_R1_H2_R1_H1_R1_H1_R1
