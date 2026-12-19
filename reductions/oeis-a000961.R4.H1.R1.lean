import OMAReductions.R_oeis_a000961_R4
import Mathlib

open Finset OMA.S_oeis_a000961

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a000961_R4_H1_R1

def H1 : Prop := ∀ m : ℕ, 0 < m → m = 1 → (((∑ k ∈ range m, k ^ m.totient) % m = m.totient % m) ↔ ∀ q : ℕ, q.Prime → q ∣ m → q ∣ m / q ^ (m.factorization q) - (m / q ^ (m.factorization q)).totient)
def H2 : Prop := ∀ m : ℕ, 0 < m → m ≠ 1 → (((∑ k ∈ range m, k ^ m.totient) % m = m.totient % m) ↔ ∀ q : ℕ, q.Prime → q ∣ m → q ∣ m / q ^ (m.factorization q) - (m / q ^ (m.factorization q)).totient)
theorem main : H1 → H2 → OMA.R_oeis_a000961_R4.H1 := by
  intro hA hB m
  intro h1
  by_cases h : m = 1
  · exact hA m h1 h
  · exact hB m h1 h
end OMA.R_oeis_a000961_R4_H1_R1
