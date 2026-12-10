# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bala’s congruence conjectures modulo 5 and 7 for OEIS A193236

## Original statement

    For each nonnegative integer $j$, put $T_j=j(j+1)/2$, and define the formal power series
    $$
    F(x)=\sum_{j\ge 0}(-3)^j(2j+1)x^{T_j}.
    $$
    A normalized reciprocal cube root is a series $A(x)\in\mathbb Q[[x]]$ with $A(0)=1$ and $A(x)^3F(x)=1$. Such a series exists. For every such $A$, the coefficients $a(m)=[x^m]A(x)$ are integers for all $m\ge 0$, and Bala’s two congruences hold for every nonnegative integer $n$.
    $$
    a(5n+4)\equiv 0\pmod 5,\qquad a(7n+5)\equiv 0\pmod 7.
    $$

## Source or original work

    Peter Bala, conjectures dated February 26, 2021 in OEIS A193236, second FORMULA (%F) line, retained in internal revision #20 of September 22, 2025. Paul D. Hanna contributed the sequence on July 18, 2011.

## Definitions and assumptions

    All series identities are formal over $\mathbb Q$. Indices start at $0$, and $[x^m]A(x)$ is the ordinary coefficient of $x^m$. The constant coefficient $[x^0]A(x)=1$ specifies the branch.
