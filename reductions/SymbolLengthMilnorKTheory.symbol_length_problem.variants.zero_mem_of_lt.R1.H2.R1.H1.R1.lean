import OMAReductions.R_SymbolLengthMilnorKTheory_symbol_length_problem_variants_zero_mem_of_lt_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_SymbolLengthMilnorKTheory_symbol_length_problem_variants_zero_mem_of_lt_R1_H2_R1_H1_R1

def H1 : Prop := ∀ m : ℕ, 3 ≤ m → m = 3 → 0 ∈ MilnorK.symbolLengthBounds (MvRatFunc (Fin m) ℂ) 2 (m + 1)
def H2 : Prop := ∀ m : ℕ, 3 ≤ m → m ≠ 3 → 0 ∈ MilnorK.symbolLengthBounds (MvRatFunc (Fin m) ℂ) 2 (m + 1)
theorem main : H1 → H2 → OMA.R_SymbolLengthMilnorKTheory_symbol_length_problem_variants_zero_mem_of_lt_R1_H2_R1.H1 := by
  intro hA hB m
  intro h1
  by_cases h : m = 3
  · exact hA m h1 h
  · exact hB m h1 h
end OMA.R_SymbolLengthMilnorKTheory_symbol_length_problem_variants_zero_mem_of_lt_R1_H2_R1_H1_R1
