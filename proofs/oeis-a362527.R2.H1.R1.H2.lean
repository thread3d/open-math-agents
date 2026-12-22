import OMAReductions.R_oeis_a362527_R2_H1_R1

-- Step oeis-a362527.R2.H1.R1.H2: hypothesis H2 of reduction oeis-a362527.R2.H1.R1
-- Credit: @thread3d; proof style adapted from the compact H3 proof on main; H2 certificate based on @Stewasev's batch proof (Apache-2.0)

open Nat OMA.S_oeis_a362527

namespace OMA.R_oeis_a362527_R2_H1_R1

/-- The largest prime not exceeding `m`, as a computable function. -/
private def nextPrime (m : ℕ) : ℕ :=
  Nat.findGreatest (fun p => p.Prime) m

private lemma sSup_prime_eq_findGreatest (m : ℕ) (hm : 2 ≤ m) :
    sSup {p : ℕ | p.Prime ∧ p ≤ m} = nextPrime m := by
  let g := nextPrime m
  have hg_mem : g.Prime ∧ g ≤ m :=
    ⟨Nat.findGreatest_spec (P := fun p => p.Prime) (n := m) (m := 2) hm Nat.prime_two,
      Nat.findGreatest_le (P := fun p => p.Prime) m⟩
  apply le_antisymm
  · refine csSup_le ?_ ?_
    · exact ⟨2, Nat.prime_two, hm⟩
    · intro p hp
      unfold nextPrime
      exact Nat.le_findGreatest hp.2 hp.1
  · apply le_csSup
    · exact ⟨m, fun p hp => hp.2⟩
    · exact hg_mem

private theorem cutoff (n : ℕ) (hn : 1 ≤ n) :
    a (n + 1) = sSup {p : ℕ | p.Prime ∧ p ≤ a n + n} := by
  obtain ⟨t, rfl⟩ := Nat.exists_eq_add_of_le hn
  rw [Nat.add_comm 1 t]
  rfl

private theorem a_succ (n : ℕ) (hn : 1 ≤ n) :
    a (n + 1) = nextPrime (a n + n) := by
  rw [cutoff n hn]
  apply sSup_prime_eq_findGreatest
  exact le_trans (OMA.R_oeis_a362527_R2.prime_at hn).two_le (Nat.le_add_right _ _)

/-- The computed values `a 513, ..., a 1025`. -/
private def gaps : List ℕ := [
  504, 512, 514, 516, 512, 502, 518, 520, 518, 522, 522, 520, 518, 516, 514, 522,
  518, 516, 526, 528, 518, 534, 526, 534, 534, 512, 522, 538, 540, 524, 540, 520,
  536, 544, 546, 548, 546, 526, 530, 552, 552, 550, 548, 556, 546, 546, 512, 546,
  552, 544, 548, 546, 562, 548, 562, 560, 562, 566, 552, 562, 572, 570, 574, 570,
  552, 578, 550, 570, 570, 576, 576, 584, 568, 560, 580, 572, 576, 570, 582, 586,
  584, 586, 594, 588, 588, 594, 590, 592, 588, 596, 576, 604, 602, 604, 606, 588,
  602, 600, 604, 608, 610, 612, 614, 616, 614, 564, 610, 620, 612, 618, 618, 622,
  612, 620, 624, 600, 624, 630, 630, 616, 624, 626, 622, 632, 636, 624, 622, 636,
  638, 640, 630, 626, 630, 646, 644, 640, 630, 644, 642, 652, 648, 654, 648, 650,
  652, 654, 656, 660, 616, 650, 658, 650, 646, 656, 660, 654, 654, 660, 670, 672,
  660, 650, 664, 666, 672, 668, 660, 672, 670, 666, 674, 676, 674, 678, 652, 680,
  688, 678, 684, 672, 686, 694, 666, 680, 688, 690, 690, 696, 696, 698, 700, 674,
  688, 692, 706, 702, 678, 696, 708, 698, 708, 714, 712, 716, 708, 714, 718, 714,
  714, 722, 718, 722, 708, 724, 716, 700, 722, 730, 722, 712, 696, 734, 718, 732,
  734, 720, 730, 740, 736, 740, 738, 730, 738, 740, 708, 736, 744, 746, 750, 744,
  742, 752, 748, 740, 748, 746, 750, 738, 756, 754, 756, 756, 758, 766, 764, 768,
  768, 766, 756, 764, 750, 768, 766, 770, 774, 762, 760, 774, 780, 774, 770, 778,
  782, 786, 772, 788, 760, 786, 788, 780, 786, 786, 766, 792, 788, 784, 798, 798,
  798, 800, 796, 780, 800, 790, 806, 798, 792, 802, 798, 800, 810, 814, 810, 798,
  816, 816, 818, 808, 794, 820, 804, 816, 824, 820, 816, 828, 828, 822, 828, 828,
  830, 834, 828, 834, 810, 838, 836, 832, 830, 798, 840, 822, 834, 844, 836, 844,
  846, 836, 844, 836, 840, 840, 844, 848, 802, 858, 852, 854, 856, 848, 858, 852,
  838, 858, 864, 866, 862, 860, 858, 864, 858, 874, 866, 870, 874, 870, 866, 880,
  864, 866, 880, 882, 876, 882, 878, 876, 888, 880, 888, 890, 882, 876, 882, 880,
  878, 894, 882, 894, 900, 894, 888, 892, 900, 888, 884, 904, 896, 900, 900, 894,
  912, 900, 900, 882, 888, 918, 916, 890, 864, 906, 916, 914, 898, 912, 920, 928,
  918, 924, 888, 930, 918, 918, 924, 902, 930, 924, 936, 930, 940, 918, 932, 936,
  940, 930, 944, 948, 942, 948, 948, 948, 952, 932, 940, 942, 948, 938, 952, 960,
  948, 944, 960, 946, 954, 966, 962, 952, 924, 960, 966, 960, 948, 966, 974, 972,
  976, 978, 974, 978, 958, 980, 982, 960, 980, 984, 978, 978, 988, 966, 974, 982,
  984, 990, 968, 990, 990, 988, 980, 1000, 998, 1000, 992, 1000, 1004, 1006, 1004, 1006,
  998, 994, 1002, 1010, 1008, 988, 1014, 1016, 1014, 1008, 1008, 1020, 1008, 1014, 1008, 1002
]

private def buildVals (start : ℕ) : List ℕ → List ℕ
  | [] => [start]
  | g :: gs => start :: buildVals (start + g) gs

private def vals : List ℕ := buildVals 127493 gaps

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
private theorem vals_ok : ∀ j : ℕ, j < 512 →
    nextPrime (vals.getD j 0 + (513 + j)) = vals.getD (j + 1) 0 ∧
      vals.getD j 0 < vals.getD (j + 1) 0 := by
  intro j hj
  interval_cases j <;>
    simp only [vals, buildVals, gaps, List.getD_cons_zero, List.getD_cons_succ]
  all_goals constructor
  all_goals first
    | (unfold nextPrime
       rw [Nat.findGreatest_eq_iff]
       refine ⟨by norm_num, fun _ => by norm_num, ?_⟩
       intro n h1 h2
       first | omega | (interval_cases n <;> norm_num))
    | norm_num

set_option maxRecDepth 1000000 in
private theorem vals_zero : vals.getD 0 0 = 127493 := by
  simp only [vals, buildVals, gaps, List.getD_cons_zero]

set_option maxRecDepth 1000000 in
private theorem vals_last : vals.getD 512 0 = 516091 := by
  simp only [vals, buildVals, gaps, List.getD_cons_zero, List.getD_cons_succ]

end OMA.R_oeis_a362527_R2_H1_R1

theorem OMA.solution : OMA.R_oeis_a362527_R2_H1_R1.H2 := by
  unfold OMA.R_oeis_a362527_R2_H1_R1.H2
  intro hstart
  open OMA.R_oeis_a362527_R2_H1_R1 in
  have hvals : ∀ j ≤ 512, OMA.S_oeis_a362527.a (513 + j) =
      OMA.R_oeis_a362527_R2_H1_R1.vals.getD j 0 := by
    intro j hj
    induction j with
    | zero =>
        rw [show 513 + 0 = 513 by omega, hstart, vals_zero]
    | succ j ih =>
        have hprev := ih (by omega)
        have hstep := (OMA.R_oeis_a362527_R2_H1_R1.vals_ok j (by omega)).1
        rw [show 513 + (j + 1) = (513 + j) + 1 by omega]
        rw [OMA.R_oeis_a362527_R2_H1_R1.a_succ (513 + j) (by omega)]
        rw [hprev, hstep]
  constructor
  · have h := hvals 512 (le_refl 512)
    rw [show 513 + 512 = 1025 by omega] at h
    rw [h, OMA.R_oeis_a362527_R2_H1_R1.vals_last]
  · intro i hi1 hi2
    let j := i - 513
    have hj : j < 512 := by omega
    have hi : i = 513 + j := by omega
    have hi' : i + 1 = 513 + (j + 1) := by omega
    rw [hi, hvals j (by omega)]
    have hnext : OMA.S_oeis_a362527.a (513 + j + 1) =
        OMA.R_oeis_a362527_R2_H1_R1.vals.getD (j + 1) 0 := by
      rw [show 513 + j + 1 = 513 + (j + 1) by omega, hvals (j + 1) (by omega)]
    rw [hnext]
    exact (OMA.R_oeis_a362527_R2_H1_R1.vals_ok j hj).2
