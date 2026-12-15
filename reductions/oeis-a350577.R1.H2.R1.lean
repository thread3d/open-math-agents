import OMAReductions.R_oeis_a350577_R1
import Mathlib

open Finset

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a350577_R1_H2_R1

def H1 : Prop := ∀ s : ℕ, s = 1 → 4 ^ s * ((range (2 ^ (3 * s))).filter (fun m : ℕ => (Nat.digits 2 m).count 1 < s)).card ≤ 27 ^ s
def H2 : Prop := ∀ s : ℕ, s ≠ 1 → 4 ^ s * ((range (2 ^ (3 * s))).filter (fun m : ℕ => (Nat.digits 2 m).count 1 < s)).card ≤ 27 ^ s
theorem main : H1 → H2 → OMA.R_oeis_a350577_R1.H2 := by
  intro hA hB s

  by_cases h : s = 1
  · exact hA s  h
  · exact hB s  h
end OMA.R_oeis_a350577_R1_H2_R1
