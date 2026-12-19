import OMAReductions.R_oeis_a362729_R1_H3_R1_H3_R1
import Mathlib

open Finset
open scoped Nat
open Finset OMA.SisterSeed
open Finset OMA.SisterSeed OMA.SisterRank1
open Finset OMA.SisterRank1
open Finset OMA.SisterRank1 OMA.SisterKappa
open Finset OMA.SisterSeed OMA.SisterKappa
open Finset OMA.SisterSeed OMA.SisterRank1 OMA.SisterKappa
open PowerSeries Finset OMA.SisterSeed OMA.SisterRank1 OMA.SisterKappa
open Finset OMA.SisterRank1 OMA.SisterH3d

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a362729_R1_H3_R1_H3_R1_H1_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 7 ≤ p → p = 7 → (∑ s ∈ Finset.Ico 1 p, ((OMA.S_oeis_a362729.c (s - 1) * OMA.S_oeis_a362729.c (p - s - 1) : ℕ) : ZMod p) * ((s : ZMod p) ^ 2)⁻¹) = 0
def H2 : Prop := ∀ p : ℕ, p.Prime → 7 ≤ p → p ≠ 7 → (∑ s ∈ Finset.Ico 1 p, ((OMA.S_oeis_a362729.c (s - 1) * OMA.S_oeis_a362729.c (p - s - 1) : ℕ) : ZMod p) * ((s : ZMod p) ^ 2)⁻¹) = 0
theorem main : H1 → H2 → OMA.R_oeis_a362729_R1_H3_R1_H3_R1.H1 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 7
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_oeis_a362729_R1_H3_R1_H3_R1_H1_R1
