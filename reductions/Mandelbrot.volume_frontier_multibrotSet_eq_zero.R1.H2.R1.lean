import OMAReductions.R_Mandelbrot_volume_frontier_multibrotSet_eq_zero_R1
import Mathlib

open MeasureTheory Mandelbrot

/-! Split at the least admissible value. -/

namespace OMA.R_Mandelbrot_volume_frontier_multibrotSet_eq_zero_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 2 ≤ n → n = 2 → volume (frontier (multibrotSet n)) = 0
def H2 : Prop := ∀ n : ℕ, 2 ≤ n → n ≠ 2 → volume (frontier (multibrotSet n)) = 0
theorem main : H1 → H2 → OMA.R_Mandelbrot_volume_frontier_multibrotSet_eq_zero_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 2
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_Mandelbrot_volume_frontier_multibrotSet_eq_zero_R1_H2_R1
