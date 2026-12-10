# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Yin’s Conjecture 4.1 on finite polygamma ratios under majorization

## Original statement

    Given the orders and parameters below, define the ratio on $x>0$ by
    $$
    Q_{a;b,p,k}(x)=\frac{\prod_{i=1}^n\psi_{p,k}^{(a_i)}(x)}
    {\prod_{i=1}^n\psi_{p,k}^{(b_i)}(x)}.
    $$
    Suppose $a\prec b$. Is $Q_{a;b,p,k}$ decreasing on $(0,\infty)$ with image exactly
    $$
    \left(
    \frac{\prod_{i=1}^n(a_i-1)!}{\prod_{i=1}^n(b_i-1)!},
    \frac{\prod_{i=1}^n a_i!}{\prod_{i=1}^n b_i!}
    \right)?
    $$
    The Lean target uses the weak reading of decreasing, $Q(x)\ge Q(y)$ whenever $0<x\le y$.

## Source or original work

    Li Yin, Monotonic properties for ratio of the generalized (p,k)-polygamma functions, Journal of Mathematical Inequalities 16(3) (2022), 915–921. DOI 10.7153/jmi-2022-16-62. Conjecture 4.1, p. 920. The derivative, equation (1.5), and strict majorization are defined on p. 916.

## Definitions and assumptions

    Let $p$ and $n$ be positive integers, $k>0$ a real number, and $a=(a_1,\ldots,a_n)$ and $b=(b_1,\ldots,b_n)$ tuples of positive integers. For $x>0$ and each positive integer $r$, use the derivative definition on p. 916 with equation (1.5).
    $$
    \psi_{p,k}(x)=\frac{\log(pk)}{k}-\sum_{j=0}^{p}\frac{1}{jk+x},
    \qquad
    \psi_{p,k}^{(r)}(x)=\frac{d^r}{dx^r}\psi_{p,k}(x).
    $$
    The sum and integral representations printed in equation (1.6) have opposite signs. Differentiating equation (1.5) gives the sign $(-1)^{r+1}$ for the finite sum.
    
    Write $a^\downarrow$ and $b^\downarrow$ for the descending rearrangements. The strict majorization relation $a\prec b$ means $a^\downarrow\ne b^\downarrow$, $\sum_{i=1}^j a_i^\downarrow\le\sum_{i=1}^j b_i^\downarrow$ for every $1\le j<n$, and $\sum_{i=1}^n a_i=\sum_{i=1}^n b_i$.
