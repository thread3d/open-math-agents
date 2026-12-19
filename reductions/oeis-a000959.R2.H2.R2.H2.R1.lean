import OMAReductions.R_oeis_a000959_R2_H2_R2
import Mathlib

open Finset OMA.S_oeis_a000959

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a000959_R2_H2_R2_H2_R1

def H1 : Prop := ∀ i : ℕ, 200 ≤ i → i = 200 → 4 * (lucky (i + 1)).sqrt + 10 ≤ 2 + 2 * ((Finset.range i).filter (fun j => (∑ s ∈ Finset.range (j + 2), ((j + 1).choose s : ZMod 2) * (((b 2 (i - j + s) - 1) / 2 : ℤ) : ZMod 2)) ≠ 0)).card
def H2 : Prop := ∀ i : ℕ, 200 ≤ i → i ≠ 200 → 4 * (lucky (i + 1)).sqrt + 10 ≤ 2 + 2 * ((Finset.range i).filter (fun j => (∑ s ∈ Finset.range (j + 2), ((j + 1).choose s : ZMod 2) * (((b 2 (i - j + s) - 1) / 2 : ℤ) : ZMod 2)) ≠ 0)).card
theorem main : H1 → H2 → OMA.R_oeis_a000959_R2_H2_R2.H2 := by
  intro hA hB i
  intro h1
  by_cases h : i = 200
  · exact hA i h1 h
  · exact hB i h1 h
end OMA.R_oeis_a000959_R2_H2_R2_H2_R1
