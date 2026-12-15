import OMAReductions.R_LatinSquare_numTransversalsZn_R1_H1_R1
import Mathlib

open LatinSquare Real Filter Asymptotics
open scoped Topology

/-! Split at the least admissible value. -/

namespace OMA.R_LatinSquare_numTransversalsZn_R1_H1_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 0 < n → n = 1 → LatinSquare.z n = Nat.card {σ : Equiv.Perm (ZMod n) // Function.Bijective fun x ↦ x + σ x}
def H2 : Prop := ∀ n : ℕ, 0 < n → n ≠ 1 → LatinSquare.z n = Nat.card {σ : Equiv.Perm (ZMod n) // Function.Bijective fun x ↦ x + σ x}
theorem main : H1 → H2 → OMA.R_LatinSquare_numTransversalsZn_R1_H1_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_LatinSquare_numTransversalsZn_R1_H1_R1_H2_R1
