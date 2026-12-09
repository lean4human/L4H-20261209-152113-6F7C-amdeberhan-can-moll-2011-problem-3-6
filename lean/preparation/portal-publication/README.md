# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Amdeberhan–Can–Moll Problem 3.6 on infinite log-concavity of necklace polynomials

## Original statement

    For a positive integer $t$, define the necklace polynomial by
    
    $$N_t(y)=\frac12(1+y)^t+\frac12(1+y^2)^{\lfloor t/2\rfloor}(1+y)^{t\bmod 2}.$$
    
    Let $a_i=[y^i]N_t(y)$ for $0\le i\le t$, and set $a_i=0$ at all other integer indices. Define the log-concavity operator by
    
    $$L(a)_i=a_i^2-a_{i-1}a_{i+1}.$$
    
    Is every such coefficient sequence infinitely log-concave, meaning that $(L^j(a))_i\ge 0$ for every integer $j\ge 0$ and every $0\le i\le t$?

## Source or original work

    Tewodros Amdeberhan, Mahir Bilen Can, and Victor H. Moll, Broken Bracelets, Molien Series, Paraffin Wax and an Elliptic Curve of Conductor 48, arXiv:1106.4693v1 (23 June 2011). §3, Problem 3.6, printed pp. 11–12, and Equation (3.2), p. 10.

## Definitions and assumptions

    The row index $t$ is a positive integer. The iteration count $j$ is a nonnegative integer and $L^0(a)=a$. Indices are integers, and every iterate is zero outside $0\le i\le t$.
