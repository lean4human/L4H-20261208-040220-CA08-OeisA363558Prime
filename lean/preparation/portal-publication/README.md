# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s A363558 prime-index coefficient formula

## Original statement

    Set $c=2$ in $\mathbb C$. For each integer $j$, interpret the summand $x^j(c+x^j)^{2j}$ as a formal power series by putting
    $$
    T_j(x)=
    \begin{cases}
    x^j(c+x^j)^{2j}, & j\ge0,\\[2pt]
    x^{2k^2-k}\bigl((1+cx^k)^{2k}\bigr)^{-1}, & j=-k,\ k\ge1.
    \end{cases}
    $$
    The inverse is taken in $\mathbb C[[x]]$ because $(1+cx^k)^{2k}$ has constant term $1$. For each $m\in\mathbb N$ including $0$, define the coefficient of the bilateral sum by
    $$
    a(m)=\sum_{j=0}^{m}[x^m]T_j(x)+\sum_{k=1}^{m}[x^m]T_{-k}(x).
    $$
    The positive-index terms start at degree at least $j$, and the negative-index terms start at degree $2k^2-k\ge k$. Thus every term omitted by these finite sums has coefficient zero at degree $m$.
    
    Prove that for every prime $p>3$,
    $$
    a(p)=p\,2^{p-1}+4^p.
    $$

## Source or original work

    Paul D. Hanna, OEIS A363558 (2023), NAME and the prime-index conjecture in FORMULA. The entry credits Hanna on August 1, 2023. The full formula has a Lean proof in the cited TrureTuring revision.

## Definitions and assumptions

    The parameter is $c=2$. The index $p$ is a natural number, with $p$ prime and $p>3$. The coefficient and both sides of the equality are in $\mathbb C$, with $p$ cast to $\mathbb C$ in the product.
