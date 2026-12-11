# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cigler’s Conjecture Fifteen on Hankel generating functions for even Catalan powers

## Original statement

    For every pair of integers $k\ge 1$ and $m\ge 1-k$, Cigler conjectures that there is a polynomial $P_{2k,m}(x)$ such that the following identity holds in the ring of formal power series over $\mathbb C$.
    $$\left(1-(-1)^{\binom{k}{2}}x^k\right)^{\binom{k+m}{2}+1}
    \sum_{n\ge 0}D_{2k,m}(n)x^n=P_{2k,m}(x).$$
    Its degree is exactly $\pi_{k+2}(m+k-1)$. It is either palindromic or skew-palindromic, with the following further requirements.
    
    - If $k\equiv 1\pmod 4$, it is palindromic for every allowed $m$.
    - If $k\equiv 0\pmod 4$, it is palindromic for odd $m$ and skew-palindromic for even $m$.
    - If $k\equiv 2\pmod 4$, it is palindromic for $m\equiv 0\pmod 4$ or $m\equiv 3\pmod 4$.
    - If $k\equiv 3\pmod 4$, it is palindromic for $m\equiv 1\pmod 4$ or $m\equiv 2\pmod 4$.

## Source or original work

    Johann Cigler, Some experimental observations about Hankel determinants of convolution powers of Catalan numbers, version two of the arXiv preprint, 2023. Section Three, Conjecture Fifteen, Equation Twenty-Eight and the degree and reciprocity clauses that follow it, on printed page nine. Equations One and Two on printed page one define the coefficients and determinants.

## Definitions and assumptions

    Let $C(x)=\sum_{n\ge 0}\frac{1}{n+1}\binom{2n}{n}x^n$ be the Catalan generating series. For a positive integer $r$ and an integer $t$, define $C_{r,t}=[x^t]C(x)^r$ if $t\ge 0$, and $C_{r,t}=0$ if $t<0$. For each integer shift $m$ and each nonnegative integer $n$, put
    $$D_{r,m}(n)=\det\bigl(C_{r,i+j+m}\bigr)_{0\le i,j<n},\qquad D_{r,m}(0)=1.$$
    For integers $j\ge 3$ and $t\ge 0$, the second polygonal number is
    $$\pi_j(t)=\frac{t\bigl((j-2)t+(j-4)\bigr)}{2}.$$
    A nonzero polynomial $P$ of degree $d$ is palindromic if $x^dP(x^{-1})=P(x)$ for every nonzero $x\in\mathbb C$, and skew-palindromic if $x^dP(x^{-1})=-P(x)$ for every such $x$.
