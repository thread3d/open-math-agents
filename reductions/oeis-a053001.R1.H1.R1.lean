import OMAReductions.R_oeis_a053001_R1
import Mathlib

open Finset ArithmeticFunction
open scoped ArithmeticFunction

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a053001_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 512 ≤ n → n = 512 → 3 * (n : ℝ) / 2 ≤ ∑ k ∈ Ioo ((n - 1) ^ 2) (n ^ 2), ∑ d ∈ k.divisorsAntidiagonal.filter (fun d => d.1 ^ 10 ≤ n ^ 11), (moebius d.1 : ℝ) * Real.log (d.2 : ℝ)
def H2 : Prop := ∀ n : ℕ, 512 ≤ n → n ≠ 512 → 3 * (n : ℝ) / 2 ≤ ∑ k ∈ Ioo ((n - 1) ^ 2) (n ^ 2), ∑ d ∈ k.divisorsAntidiagonal.filter (fun d => d.1 ^ 10 ≤ n ^ 11), (moebius d.1 : ℝ) * Real.log (d.2 : ℝ)
theorem main : H1 → H2 → OMA.R_oeis_a053001_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 512
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a053001_R1_H1_R1
