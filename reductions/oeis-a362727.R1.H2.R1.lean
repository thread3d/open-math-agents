import OMAReductions.R_oeis_a362727_R1
import Mathlib

open PowerSeries Finset
open scoped PowerSeries Nat
open Finset
open scoped PowerSeries
open PowerSeries

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a362727_R1_H2_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 7 ≤ p → p = 7 → (∑ s ∈ Finset.Ico 1 p, (((∑ i ∈ Finset.range s, (-1 : ℤ) ^ i * (((s) - 1).choose i : ℤ) * ((2 * (s) - i - 1).choose ((s) - i) : ℤ) ^ 2) * (∑ i ∈ Finset.range (p - s), (-1 : ℤ) ^ i * (((p - s) - 1).choose i : ℤ) * ((2 * (p - s) - i - 1).choose ((p - s) - i) : ℤ) ^ 2) : ℤ) : ZMod p) * ((s : ZMod p) ^ 2)⁻¹) = 0
def H2 : Prop := ∀ p : ℕ, p.Prime → 7 ≤ p → p ≠ 7 → (∑ s ∈ Finset.Ico 1 p, (((∑ i ∈ Finset.range s, (-1 : ℤ) ^ i * (((s) - 1).choose i : ℤ) * ((2 * (s) - i - 1).choose ((s) - i) : ℤ) ^ 2) * (∑ i ∈ Finset.range (p - s), (-1 : ℤ) ^ i * (((p - s) - 1).choose i : ℤ) * ((2 * (p - s) - i - 1).choose ((p - s) - i) : ℤ) ^ 2) : ℤ) : ZMod p) * ((s : ZMod p) ^ 2)⁻¹) = 0
theorem main : H1 → H2 → OMA.R_oeis_a362727_R1.H2 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 7
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_oeis_a362727_R1_H2_R1
