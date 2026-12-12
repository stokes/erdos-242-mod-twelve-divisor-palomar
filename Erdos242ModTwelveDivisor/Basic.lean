module

public import Mathlib.Tactic

public section

/-!
# Proof of the mod-12 divisor criterion for Erdős Problem #242
-/

namespace Erdos242ModTwelveDivisor

/-- Elementary proof of the $r = 3$ divisor criterion for the Erdős–Straus conjecture. -/
theorem mod_twelve_divisor_proof
    (n : ℕ) (hn : 2 < n) (hn12 : n % 12 = 1)
    (hdiv : ∃ q, q ∣ (n + 3) / 4 ∧ q % 3 = 2) :
    ∃ x y z : ℕ, 1 ≤ x ∧ x < y ∧ y < z ∧
      (4 / n : ℚ) = 1 / x + 1 / y + 1 / z := by
  obtain ⟨q, ⟨v, hv⟩, hq3⟩ := hdiv
  set x := (n + 3) / 4
  have hx4 : 4 * x = n + 3 := by omega
  have hx1 : 1 ≤ x := by omega
  have hq2 : 2 ≤ q := by omega
  have hv1 : 1 ≤ v := by
    by_contra hv0
    have : v = 0 := by omega
    simp [this] at hv
    omega
  have hu3 : 3 ∣ n * q + 1 := by
    have : (n * q + 1) % 3 = 0 := by
      rw [Nat.add_mod, Nat.mul_mod, show n % 3 = 1 by omega, hq3]
    exact Nat.dvd_of_mod_eq_zero this
  obtain ⟨u, hu⟩ := hu3
  have hqu : q < u := by nlinarith
  refine ⟨x, u * v, n * x * u, hx1, ?_, ?_, ?_⟩
  · calc x = q * v := hv
      _ < u * v := Nat.mul_lt_mul_of_pos_right hqu (by omega)
  · have hnx : 1 < n * q := by nlinarith
    calc u * v = 1 * (u * v) := (one_mul _).symm
      _ < (n * q) * (u * v) := Nat.mul_lt_mul_of_pos_right hnx (by nlinarith)
      _ = n * (q * v) * u := by ring
      _ = n * x * u := by rw [← hv]
  · have hx4q : (4 : ℚ) * x = n + 3 := by exact_mod_cast hx4
    have hvq : (x : ℚ) = q * v := by exact_mod_cast hv
    have huq : (n : ℚ) * q + 1 = 3 * u := by exact_mod_cast hu
    have hu1 : 1 ≤ u := by omega
    push_cast
    field_simp
    linear_combination (u : ℚ) * v * hx4q - (v : ℚ) * huq - (n : ℚ) * hvq

end Erdos242ModTwelveDivisor
