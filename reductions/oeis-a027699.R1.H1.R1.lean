import OMAReductions.R_oeis_a027699_R1
import Mathlib

open OMA.S_oeis_a027699

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a027699_R1_H1_R1

def H1 : Prop := ∀ m : ℕ, 32 ≤ m → m = 32 → 0 ≤ ∑ n ∈ (Finset.range (m + 1)).filter (fun n => n % 6 = 1 ∨ n % 6 = 5), if s2 n % 2 = 1 then (1 : ℤ) else -1
def H2 : Prop := ∀ m : ℕ, 32 ≤ m → m ≠ 32 → 0 ≤ ∑ n ∈ (Finset.range (m + 1)).filter (fun n => n % 6 = 1 ∨ n % 6 = 5), if s2 n % 2 = 1 then (1 : ℤ) else -1
theorem main : H1 → H2 → OMA.R_oeis_a027699_R1.H1 := by
  intro hA hB m
  intro h1
  by_cases h : m = 32
  · exact hA m h1 h
  · exact hB m h1 h
end OMA.R_oeis_a027699_R1_H1_R1
