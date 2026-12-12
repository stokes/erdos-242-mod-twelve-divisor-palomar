module

public import Erdos242ModTwelveDivisor

public section

/-!
# Proved solution

Comparator checks that `Erdos242.erdos_242.variants.mod_twelve_divisor` below matches
`Challenge.lean` and uses only the permitted axioms.
-/

namespace Erdos242

theorem erdos_242.variants.mod_twelve_divisor
    (n : ℕ) (hn : 2 < n) (hn12 : n % 12 = 1)
    (hdiv : ∃ q, q ∣ (n + 3) / 4 ∧ q % 3 = 2) :
    ∃ x y z : ℕ, 1 ≤ x ∧ x < y ∧ y < z ∧
      (4 / n : ℚ) = 1 / x + 1 / y + 1 / z :=
  Erdos242ModTwelveDivisor.mod_twelve_divisor_proof n hn hn12 hdiv

end Erdos242
