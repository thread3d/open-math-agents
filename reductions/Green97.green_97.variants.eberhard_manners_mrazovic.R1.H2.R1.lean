import OMAReductions.R_Green97_green_97_variants_eberhard_manners_mrazovic_R1
import Mathlib

open Green97 Filter Asymptotics
open scoped Nat

/-! Split at the least admissible value. -/

namespace OMA.R_Green97_green_97_variants_eberhard_manners_mrazovic_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 0 < n → n = 1 → numAdditiveTriples n = n.factorial * Nat.card {σ : Equiv.Perm (ZMod n) // Function.Bijective fun x ↦ x + σ x}
def H2 : Prop := ∀ n : ℕ, 0 < n → n ≠ 1 → numAdditiveTriples n = n.factorial * Nat.card {σ : Equiv.Perm (ZMod n) // Function.Bijective fun x ↦ x + σ x}
theorem main : H1 → H2 → OMA.R_Green97_green_97_variants_eberhard_manners_mrazovic_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_Green97_green_97_variants_eberhard_manners_mrazovic_R1_H2_R1
