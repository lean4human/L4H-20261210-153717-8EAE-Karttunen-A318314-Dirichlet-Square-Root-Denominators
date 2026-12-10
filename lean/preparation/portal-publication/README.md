# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Karttunen's denominator conjecture for the Dirichlet square root in OEIS A318314

## Original statement

    For the denominator sequence $a$ defined below, prove the entire conjectured block in OEIS A318314:
    
    - For every positive integer $n$,
      $$a(n)=\mathrm{A006519}(n)\,\mathrm{A317934}(n)=2^{v_2(n)}B(n).$$
    - The function $a$ is multiplicative: $a(1)=1$ and $a(mn)=a(m)a(n)$ for all positive coprime integers $m,n$.
    - For every nonnegative integer $e$,
      $$a(2^e)=2^{T(e)}.$$
    - For every odd prime $p$ and nonnegative integer $e$,
      $$a(p^e)=2^{e-s(e)}.$$
    - Equivalently, the prime-power formulas combine into
      $$a(p^e)=2^{(2-(p\bmod 2))e-s(e)}$$
      for every prime $p$ and every nonnegative integer $e$.
    
    The recurrence determines $f$ uniquely on the positive integers. The formal statement includes its existence and positive-index uniqueness and verifies that the natural-number exponent in the combined formula agrees with the ordinary integer expression.

## Source or original work

    Antti Karttunen and Andrew Howroyd, The On-Line Encyclopedia of Integer Sequences (OEIS), A318314, entry dated August 29, 2018. Karttunen’s conjectured formulas dated September 3–7, 2018, in the internal entry's %F records.

## Definitions and assumptions

    For a positive integer $n$, let $g(n)=\mathrm{A068068}(n)$ count its positive odd unitary divisors, namely divisors $d\mid n$ with $d$ odd and $\gcd(d,n/d)=1$. Define the rational sequence $f$ on the positive integers by
    $$
    f(1)=1,\qquad f(n)=\frac{g(n)-\sum_{d\mid n,\ 1<d<n} f(d)f(n/d)}{2}\quad(n>1).
    $$
    Let $a(n)=\operatorname{den}(f(n))$, where $\operatorname{den}$ is the positive denominator in lowest terms, with $\operatorname{den}(0)=1$.
    
    Write $v_p(n)$ for the exponent of the prime $p$ in $n$ and $s(e)=\mathrm{A000120}(e)$ for the sum of the binary digits of $e$, including $s(0)=0$. Define $T(e)=\mathrm{A005187}(e)$ by $T(0)=0$ and $T(e)=e+T(\lfloor e/2\rfloor)$ for $e>0$. The auxiliary sequence $B(n)=\mathrm{A317934}(n)$ is independently specified by
    $$
    B(n)=\prod_{p\mid n,\ p\text{ prime}} 2^{v_p(n)-s(v_p(n))}.
    $$
    Here $\mathrm{A006519}(n)=2^{v_2(n)}$, $\mathrm{A011371}(e)=e-s(e)$, and $\mathrm{A000035}(p)=p\bmod 2$. All empty products equal $1$. The exponents in the formulas use ordinary integer subtraction.
