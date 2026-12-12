# Erdős Problem #242: Mod-12 Divisor Criterion (Palomar Entry)

Lean 4 formalization of `Erdos242.erdos_242.variants.mod_twelve_divisor`, a solved variant of Erdős Problem #242 (the Erdős–Straus conjecture):

For every $n > 2$ with $n \equiv 1 \pmod{12}$, if $(n + 3) / 4$ has a divisor $q \equiv 2 \pmod 3$, then there exist distinct integers $1 \le x < y < z$ such that
$$\frac{4}{n} = \frac{1}{x} + \frac{1}{y} + \frac{1}{z}.$$

Companion Palomar submission for [`google-deepmind/formal-conjectures#10339`](https://github.com/google-deepmind/formal-conjectures/pull/10339).
