import OMAReductions.R_oeis_a362726_R1_H3_R1_H3_R1
import Mathlib

open Finset
open scoped Nat
open Finset OMA.SisterSeed
open Finset OMA.SisterSeed OMA.SisterRank1
open Finset OMA.SisterRank1
open Finset OMA.SisterRank1 OMA.SisterKappa
open Finset OMA.SisterSeed OMA.SisterKappa
open Finset OMA.SisterSeed OMA.SisterRank1 OMA.SisterKappa
open PowerSeries Finset OMA.S_oeis_a362726 OMA.SisterSeed OMA.SisterRank1 OMA.SisterKappa
open OMA.S_oeis_a362726

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a362726_R1_H3_R1_H3_R1_H1_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 7 ≤ p → p = 7 → (10 : ZMod (p ^ 2)) * ∑ s ∈ Finset.Ico 1 p, (((A208675 (p - s) : ℕ) : ℤ) : ZMod (p ^ 2)) * (((6 * (A208675 s : ℤ) - (A208675 (p + s) : ℤ) : ℤ) : ZMod (p ^ 2)) + 3 * (p : ZMod (p ^ 2)) * (((A208675 s : ℕ) : ℤ) : ZMod (p ^ 2)) * ((s : ℕ) : ZMod (p ^ 2))⁻¹) * ((s * (p - s) : ℕ) : ZMod (p ^ 2))⁻¹ = 3 * ∑ k ∈ Finset.Ico 1 p, (((k : ℕ) : ZMod (p ^ 2))⁻¹) ^ 2
def H2 : Prop := ∀ p : ℕ, p.Prime → 7 ≤ p → p ≠ 7 → (10 : ZMod (p ^ 2)) * ∑ s ∈ Finset.Ico 1 p, (((A208675 (p - s) : ℕ) : ℤ) : ZMod (p ^ 2)) * (((6 * (A208675 s : ℤ) - (A208675 (p + s) : ℤ) : ℤ) : ZMod (p ^ 2)) + 3 * (p : ZMod (p ^ 2)) * (((A208675 s : ℕ) : ℤ) : ZMod (p ^ 2)) * ((s : ℕ) : ZMod (p ^ 2))⁻¹) * ((s * (p - s) : ℕ) : ZMod (p ^ 2))⁻¹ = 3 * ∑ k ∈ Finset.Ico 1 p, (((k : ℕ) : ZMod (p ^ 2))⁻¹) ^ 2
theorem main : H1 → H2 → OMA.R_oeis_a362726_R1_H3_R1_H3_R1.H1 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 7
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_oeis_a362726_R1_H3_R1_H3_R1_H1_R1
