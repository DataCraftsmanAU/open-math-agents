import OMAReductions.R_Erdos1052_erdos_1052_R4_H1_R1_H1_R2_H2_R2
import Mathlib

/-!
# Proof of `Erdos1052.erdos_1052.R4.H1.R1.H1.R2.H2.R2.H1`

`H1` of the split reduction: at most one prime factor of m exceeds sqrt m. Two distinct
such primes a < b both divide m and are coprime, so a * b divides m. Each is above sqrt m,
so a * b > a * a > m, yet a positive divisor of m is at most m.
-/

namespace OMA.Proof_e1052_R4_H1_R1_H1_R2_H2_R2_H1

theorem OMA.solution : OMA.R_Erdos1052_erdos_1052_R4_H1_R1_H1_R2_H2_R2.H1 := by
  intro m
  rw [Finset.card_le_one]
  intro a ha b hb
  by_contra hab
  obtain ⟨hpa, hadv, hm0⟩ := Nat.mem_primeFactors.mp (Finset.mem_filter.mp ha).1
  obtain ⟨hqa, hbdv, _⟩ := Nat.mem_primeFactors.mp (Finset.mem_filter.mp hb).1
  have hma := (Finset.mem_filter.mp ha).2
  have hmb := (Finset.mem_filter.mp hb).2
  rw [pow_two] at hma
  rw [pow_two] at hmb
  have hpos : 0 < m := Nat.pos_of_ne_zero hm0
  have ha2 : 2 <= a := hpa.two_le
  have hb2 : 2 <= b := hqa.two_le
  have hprod : a * b <= m := Nat.le_of_dvd hpos
    (Nat.Coprime.mul_dvd_of_dvd_of_dvd ((Nat.coprime_primes hpa hqa).mpr hab) hadv hbdv)
  rcases lt_trichotomy a b with hlt | heq | hgt
  · exact (Nat.not_lt.mpr hprod) (lt_trans hma (Nat.mul_lt_mul_of_pos_left hlt (by omega)))
  · exact hab heq
  · have hba : b * a <= m := by rwa [mul_comm]
    exact (Nat.not_lt.mpr hba) (lt_trans hmb (Nat.mul_lt_mul_of_pos_left hgt (by omega)))

end OMA.Proof_e1052_R4_H1_R1_H1_R2_H2_R2_H1
