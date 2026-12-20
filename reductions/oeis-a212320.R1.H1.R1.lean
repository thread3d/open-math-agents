import OMAReductions.R_oeis_a212320_R1
import Mathlib

open OMA.S_oeis_a212320

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a212320_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 4 ≤ n → pr n % 4 = 3 → n = 4 → ¬ Set.InjOn (fun k : ℕ => k.factorial % pr n) (Set.Ioo 1 (pr n))
def H2 : Prop := ∀ n : ℕ, 4 ≤ n → pr n % 4 = 3 → n ≠ 4 → ¬ Set.InjOn (fun k : ℕ => k.factorial % pr n) (Set.Ioo 1 (pr n))
theorem main : H1 → H2 → OMA.R_oeis_a212320_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 4
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a212320_R1_H1_R1
