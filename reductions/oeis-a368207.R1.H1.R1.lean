import OMAReductions.R_oeis_a368207_R1
import Mathlib

open Finset Filter Topology ArithmeticFunction OMA.S_oeis_a368207

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a368207_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 0 < n → n = 1 → 2 * a n = sigma 1 n + ∑ d ∈ n.divisors.filter (fun d => n ≤ 2 * d ^ 2 ∧ d ^ 2 < 2 * n), if d ^ 2 = n then 2 * d - 1 else max 1 (2 * (2 * min d (n / d) - max d (n / d)))
def H2 : Prop := ∀ n : ℕ, 0 < n → n ≠ 1 → 2 * a n = sigma 1 n + ∑ d ∈ n.divisors.filter (fun d => n ≤ 2 * d ^ 2 ∧ d ^ 2 < 2 * n), if d ^ 2 = n then 2 * d - 1 else max 1 (2 * (2 * min d (n / d) - max d (n / d)))
theorem main : H1 → H2 → OMA.R_oeis_a368207_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a368207_R1_H1_R1
