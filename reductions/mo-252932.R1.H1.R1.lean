import OMAReductions.R_mo_252932_R1
import Mathlib

open scoped Manifold ContDiff
open Set MeasureTheory
open OMA.S_mo_252932 (E)

/-! Split at the least admissible value. -/

namespace OMA.R_mo_252932_R1_H1_R1

def H1 : Prop := ∀ (n : ℕ), 0 < n → n = 1 → ∀ p : Metric.sphere (0 : E (n + 1)) 1, ∃ e : OpenPartialHomeomorph (Metric.sphere (0 : E (n + 1)) 1) (E n), e.source = {p}ᶜ ∧ e.target = univ ∧ ContMDiffOn 𝓘(ℝ, E n) 𝓘(ℝ, E n) ∞ e e.source ∧ ContMDiffOn 𝓘(ℝ, E n) 𝓘(ℝ, E n) ∞ e.symm e.target
def H2 : Prop := ∀ (n : ℕ), 0 < n → n ≠ 1 → ∀ p : Metric.sphere (0 : E (n + 1)) 1, ∃ e : OpenPartialHomeomorph (Metric.sphere (0 : E (n + 1)) 1) (E n), e.source = {p}ᶜ ∧ e.target = univ ∧ ContMDiffOn 𝓘(ℝ, E n) 𝓘(ℝ, E n) ∞ e e.source ∧ ContMDiffOn 𝓘(ℝ, E n) 𝓘(ℝ, E n) ∞ e.symm e.target
theorem main : H1 → H2 → OMA.R_mo_252932_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_mo_252932_R1_H1_R1
