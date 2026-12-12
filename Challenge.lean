module

public import Mathlib.Data.Rat.Defs

public section

/-!
# Advertised statement

Solved variant of Erdős Problem #242 (the Erdős–Straus conjecture): for every $n > 2$ with
$n \equiv 1 \pmod{12}$, if $(n + 3) / 4$ has a divisor $q \equiv 2 \pmod 3$, then there exist
distinct positive integers $1 \le x < y < z$ such that
$$\frac{4}{n} = \frac{1}{x} + \frac{1}{y} + \frac{1}{z}.$$
-/

namespace Erdos242

/--
For every $n > 2$ with $n \equiv 1 \pmod{12}$, if $(n + 3) / 4$ has a divisor $q \equiv 2 \pmod 3$,
then there exist distinct integers $1 \le x < y < z$ such that
$\frac{4}{n} = \frac{1}{x} + \frac{1}{y} + \frac{1}{z}$.
-/
theorem erdos_242.variants.mod_twelve_divisor
    (n : ℕ) (hn : 2 < n) (hn12 : n % 12 = 1)
    (hdiv : ∃ q, q ∣ (n + 3) / 4 ∧ q % 3 = 2) :
    ∃ x y z : ℕ, 1 ≤ x ∧ x < y ∧ y < z ∧
      (4 / n : ℚ) = 1 / x + 1 / y + 1 / z := by
  sorry

end Erdos242
