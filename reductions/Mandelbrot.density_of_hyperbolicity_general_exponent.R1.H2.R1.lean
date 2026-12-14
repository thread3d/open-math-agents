import OMAReductions.R_Mandelbrot_density_of_hyperbolicity_general_exponent_R1
import Mathlib

open Mandelbrot

/-! Split at the least admissible value. -/

namespace OMA.R_Mandelbrot_density_of_hyperbolicity_general_exponent_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 2 ≤ n → n = 2 → multibrotSet n = {c : ℂ | ∀ k, ‖(fun z ↦ z ^ n + c)^[k] 0‖ ≤ 2 ^ (n - 1 : ℝ)⁻¹}
def H2 : Prop := ∀ n : ℕ, 2 ≤ n → n ≠ 2 → multibrotSet n = {c : ℂ | ∀ k, ‖(fun z ↦ z ^ n + c)^[k] 0‖ ≤ 2 ^ (n - 1 : ℝ)⁻¹}
theorem main : H1 → H2 → OMA.R_Mandelbrot_density_of_hyperbolicity_general_exponent_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 2
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_Mandelbrot_density_of_hyperbolicity_general_exponent_R1_H2_R1
