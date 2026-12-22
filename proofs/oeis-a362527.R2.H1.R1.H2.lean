import OMAReductions.R_oeis_a362527_R2_H1_R1
import Mathlib

-- Step oeis-a362527.R2.H1.R1.H2: hypothesis H2 of reduction oeis-a362527.R2.H1.R1
-- Credit: @thread3d; compact proof adapted from @jeonbik's H1 proof and @Stewasev's H2 certificate (Apache-2.0)

open Nat OMA.S_oeis_a362527 OMA.R_oeis_a362527_R2

private def vals : List ℕ := [
  127493, 127997, 128509, 129023, 129539, 130051, 130553, 131071, 131591, 132109, 132631, 133153, 133673, 134191, 134707, 135221,
  135743, 136261, 136777, 137303, 137831, 138349, 138883, 139409, 139943, 140477, 140989, 141511, 142049, 142589, 143113, 143653,
  144173, 144709, 145253, 145799, 146347, 146893, 147419, 147949, 148501, 149053, 149603, 150151, 150707, 151253, 151799, 152311,
  152857, 153409, 153953, 154501, 155047, 155609, 156157, 156719, 157279, 157841, 158407, 158959, 159521, 160093, 160663, 161237,
  161807, 162359, 162937, 163487, 164057, 164627, 165203, 165779, 166363, 166931, 167491, 168071, 168643, 169219, 169789, 170371,
  170957, 171541, 172127, 172721, 173309, 173897, 174491, 175081, 175673, 176261, 176857, 177433, 178037, 178639, 179243, 179849,
  180437, 181039, 181639, 182243, 182851, 183461, 184073, 184687, 185303, 185917, 186481, 187091, 187711, 188323, 188941, 189559,
  190181, 190793, 191413, 192037, 192637, 193261, 193891, 194521, 195137, 195761, 196387, 197009, 197641, 198277, 198901, 199523,
  200159, 200797, 201437, 202067, 202693, 203323, 203969, 204613, 205253, 205883, 206527, 207169, 207821, 208469, 209123, 209771,
  210421, 211073, 211727, 212383, 213043, 213659, 214309, 214967, 215617, 216263, 216919, 217579, 218233, 218887, 219547, 220217,
  220889, 221549, 222199, 222863, 223529, 224201, 224869, 225529, 226201, 226871, 227537, 228211, 228887, 229561, 230239, 230891,
  231571, 232259, 232937, 233621, 234293, 234979, 235673, 236339, 237019, 237707, 238397, 239087, 239783, 240479, 241177, 241877,
  242551, 243239, 243931, 244637, 245339, 246017, 246713, 247421, 248119, 248827, 249541, 250253, 250969, 251677, 252391, 253109,
  253823, 254537, 255259, 255977, 256699, 257407, 258131, 258847, 259547, 260269, 260999, 261721, 262433, 263129, 263863, 264581,
  265313, 266047, 266767, 267497, 268237, 268973, 269713, 270451, 271181, 271919, 272659, 273367, 274103, 274847, 275593, 276343,
  277087, 277829, 278581, 279329, 280069, 280817, 281563, 282313, 283051, 283807, 284561, 285317, 286073, 286831, 287597, 288361,
  289129, 289897, 290663, 291419, 292183, 292933, 293701, 294467, 295237, 296011, 296773, 297533, 298307, 299087, 299861, 300631,
  301409, 302191, 302977, 303749, 304537, 305297, 306083, 306871, 307651, 308437, 309223, 309989, 310781, 311569, 312353, 313151,
  313949, 314747, 315547, 316343, 317123, 317923, 318713, 319519, 320317, 321109, 321911, 322709, 323509, 324319, 325133, 325943,
  326741, 327557, 328373, 329191, 329999, 330793, 331613, 332417, 333233, 334057, 334877, 335693, 336521, 337349, 338171, 338999,
  339827, 340657, 341491, 342319, 343153, 343963, 344801, 345637, 346469, 347299, 348097, 348937, 349759, 350593, 351437, 352273,
  353117, 353963, 354799, 355643, 356479, 357319, 358159, 359003, 359851, 360653, 361511, 362363, 363217, 364073, 364921, 365779,
  366631, 367469, 368327, 369191, 370057, 370919, 371779, 372637, 373501, 374359, 375233, 376099, 376969, 377843, 378713, 379579,
  380459, 381323, 382189, 383069, 383951, 384827, 385709, 386587, 387463, 388351, 389231, 390119, 391009, 391891, 392767, 393649,
  394529, 395407, 396301, 397183, 398077, 398977, 399871, 400759, 401651, 402551, 403439, 404323, 405227, 406123, 407023, 407923,
  408817, 409729, 410629, 411529, 412411, 413299, 414217, 415133, 416023, 416887, 417793, 418709, 419623, 420521, 421433, 422353,
  423281, 424199, 425123, 426011, 426941, 427859, 428777, 429701, 430603, 431533, 432457, 433393, 434323, 435263, 436181, 437113,
  438049, 438989, 439919, 440863, 441811, 442753, 443701, 444649, 445597, 446549, 447481, 448421, 449363, 450311, 451249, 452201,
  453161, 454109, 455053, 456013, 456959, 457913, 458879, 459841, 460793, 461717, 462677, 463643, 464603, 465551, 466517, 467491,
  468463, 469439, 470417, 471391, 472369, 473327, 474307, 475289, 476249, 477229, 478213, 479191, 480169, 481157, 482123, 483097,
  484079, 485063, 486053, 487021, 488011, 489001, 489989, 490969, 491969, 492967, 493967, 494959, 495959, 496963, 497969, 498973,
  499979, 500977, 501971, 502973, 503983, 504991, 505979, 506993, 508009, 509023, 510031, 511039, 512059, 513067, 514081, 515089,
  516091
]

private def primeCheck (p : ℕ) : Bool :=
  p < 600000 && 1 < p &&
    (List.range 800).all fun d => d < 2 || p < d * d || p % d != 0

private def compositeCheck (m : ℕ) : Bool :=
  (List.range 800).any fun d => 2 <= d && d < m && m % d == 0

private def stepCheck (v w i : ℕ) : Bool :=
  primeCheck w && w <= v + i && v < w &&
    (List.range (v + i - w)).all fun t => compositeCheck (w + 1 + t)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 4000000 in
private theorem prime_of_check {p : ℕ} (h : primeCheck p = true) : p.Prime := by
  simp only [primeCheck, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨hbound, hp1⟩, hall⟩ := h
  by_contra hnot
  have hmf : p.minFac.Prime := Nat.minFac_prime (by omega)
  have hdvd : p.minFac ∣ p := Nat.minFac_dvd p
  have hsq : p.minFac ^ 2 ≤ p := by
    have := Nat.minFac_sq_le_self (by omega) hnot
    simpa [sq] using this
  have hlt : p.minFac < 800 := by nlinarith
  have hmem : p.minFac ∈ List.range 800 := List.mem_range.mpr hlt
  have := List.all_eq_true.mp hall _ hmem
  simp only [Bool.or_eq_true, decide_eq_true_eq, bne_iff_ne] at this
  exact Or.elim this
    (fun h => Or.elim h
      (fun h2 => by have := hmf.two_le; omega)
      (fun h3 => by
        have heq : p.minFac ^ 2 = p.minFac * p.minFac := by ring
        omega))
    (fun h4 => h4 (Nat.mod_eq_zero_of_dvd hdvd))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 4000000 in
private theorem not_prime_of_compositeCheck {m : ℕ} (h : compositeCheck m = true) :
    ¬ m.Prime := by
  simp only [compositeCheck, List.any_eq_true, Bool.and_eq_true, decide_eq_true_eq,
    beq_iff_eq] at h
  obtain ⟨d, _, ⟨⟨hd2, hdm⟩, hmod⟩⟩ := h
  intro hp
  have hdvd : d ∣ m := Nat.dvd_of_mod_eq_zero hmod
  rcases hp.eq_one_or_self_of_dvd d hdvd with h1 | h2
  · omega
  · omega

private theorem step_exact {i v w : ℕ} (hi : 1 ≤ i) (ha : a i = v)
    (h : stepCheck v w i = true) : a (i + 1) = w := by
  simp only [stepCheck, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨hprime, hwle⟩, hvw⟩, hall⟩ := h
  have hwprime : w.Prime := prime_of_check hprime
  have hge : w ≤ a (i + 1) := candidate_le (by omega) hwprime (by rw [ha]; omega)
  have hle : a (i + 1) ≤ v + i := by
    have := step_bound (n := i) (by omega)
    rw [ha] at this; exact this
  by_contra hne
  have hgt : w < a (i + 1) := lt_of_le_of_ne hge (Ne.symm hne)
  obtain ⟨t, ht⟩ : ∃ t, a (i + 1) = w + 1 + t := ⟨a (i + 1) - w - 1, by omega⟩
  have htlt : t < v + i - w := by omega
  have hcomp := List.all_eq_true.mp hall t (List.mem_range.mpr htlt)
  rw [← ht] at hcomp
  exact not_prime_of_compositeCheck hcomp (prime_at (by omega))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 4000000 in
private theorem table_check :
    (List.range 512).all (fun k =>
      stepCheck (vals.getD k 0) (vals.getD (k + 1) 0) (k + 513)) = true := by
  decide +kernel

private theorem a_eq_vals (hstart : a 513 = 127493) :
    ∀ i : ℕ, 513 ≤ i → i ≤ 1025 → a i = vals.getD (i - 513) 0 := by
  intro i hi
  induction i, hi using Nat.le_induction with
  | base =>
    intro _
    rw [hstart]
    decide
  | succ i hi ih =>
    intro hle
    have hstep := List.all_eq_true.mp table_check (i - 513)
      (List.mem_range.mpr (by omega))
    have hprev := ih (by omega)
    have h := step_exact (i := i) (v := vals.getD (i - 513) 0)
      (w := vals.getD ((i - 513) + 1) 0) (by omega) hprev (by
        have e1 : i - 513 + 513 = i := by omega
        rw [e1] at hstep
        exact hstep)
    have e2 : i + 1 - 513 = (i - 513) + 1 := by omega
    rw [e2]
    exact h

theorem OMA.solution : OMA.R_oeis_a362527_R2_H1_R1.H2 := by
  intro hstart
  constructor
  · have h := a_eq_vals hstart 1025 (by omega) (by omega)
    rw [h]
    decide +kernel
  · intro i hi1 hi2
    have h1 := a_eq_vals hstart i (by omega) (by omega)
    have h2 := a_eq_vals hstart (i + 1) (by omega) (by omega)
    rw [h1, h2]
    have hstep := List.all_eq_true.mp table_check (i - 513)
      (List.mem_range.mpr (by omega))
    simp only [stepCheck, Bool.and_eq_true, decide_eq_true_eq] at hstep
    have e2 : i + 1 - 513 = (i - 513) + 1 := by omega
    rw [e2]
    obtain ⟨⟨⟨_, _⟩, hvw⟩, _⟩ := hstep
    exact hvw
