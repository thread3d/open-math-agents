import OMAReductions.R_mo_479729_R1
import Mathlib

open Multiset Nat.Partition OMA.S_mo_479729
open Multiset OMA.S_mo_479729
open OMA.S_mo_479729 Nat
open Nat
open Nat OMA.S_mo_479729
open OMA.S_mo_479729
open OMA.S_mo_479729 PartitionRatio PartitionBandData

/-! Split at the least admissible value. -/

namespace OMA.R_mo_479729_R1_H1_R1

def H1 : Prop := ∀ m : ℕ, 26 ≤ m → m = 26 → Fintype.card (Nat.Partition (m-1)) * Fintype.card (Nat.Partition (m+1)) < Fintype.card (Nat.Partition m)^2
def H2 : Prop := ∀ m : ℕ, 26 ≤ m → m ≠ 26 → Fintype.card (Nat.Partition (m-1)) * Fintype.card (Nat.Partition (m+1)) < Fintype.card (Nat.Partition m)^2
theorem main : H1 → H2 → OMA.R_mo_479729_R1.H1 := by
  intro hA hB m
  intro h1
  by_cases h : m = 26
  · exact hA m h1 h
  · exact hB m h1 h
end OMA.R_mo_479729_R1_H1_R1
