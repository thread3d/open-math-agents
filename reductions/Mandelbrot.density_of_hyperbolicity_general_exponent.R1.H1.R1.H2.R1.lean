import OMAReductions.R_Mandelbrot_density_of_hyperbolicity_general_exponent_R1_H1_R1
import Mathlib

open Mandelbrot

/-! Split at the least admissible value. -/

namespace OMA.R_Mandelbrot_density_of_hyperbolicity_general_exponent_R1_H1_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 2 ≤ n → n = 2 → interior (multibrotSet n) ⊆ closure {c | ∃ m z, IsAttractingCycle (fun z ↦ z ^ n + c) m z}
def H2 : Prop := ∀ n : ℕ, 2 ≤ n → n ≠ 2 → interior (multibrotSet n) ⊆ closure {c | ∃ m z, IsAttractingCycle (fun z ↦ z ^ n + c) m z}
theorem main : H1 → H2 → OMA.R_Mandelbrot_density_of_hyperbolicity_general_exponent_R1_H1_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 2
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_Mandelbrot_density_of_hyperbolicity_general_exponent_R1_H1_R1_H2_R1
