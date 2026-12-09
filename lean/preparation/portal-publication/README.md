# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Is the antidistinguishability overlap bound non-tight for every n ≥ 10?

## Original statement

    Corollary 5.4 guarantees that $n$ pure states are antidistinguishable if every pair with distinct indices has absolute inner product at most $c_n=\sqrt{(n-2)/(2(n-1))}$. Section 6 asks about the tightness of this bound for $n\ge 5$. In the range $n\ge10$, is it the case that for every $n$ there exists a real $\varepsilon>0$ such that, in every finite dimension $d$, any family of $n$ unit vectors $\psi_0,\ldots,\psi_{n-1}\in\mathbb C^d$ satisfying
    
    $$|\langle\psi_i,\psi_j\rangle|^2\le \frac{n-2}{2(n-1)}+\varepsilon\qquad(i\ne j)$$
    
    is antidistinguishable?
    
    Equivalently, for each $n\ge10$, the bound fails to be tight, where tightness means that every $\varepsilon>0$ admits a family satisfying the displayed overlap bound and having no antidistinguishing measurement.

## Source or original work

    Nathaniel Johnston, Vincent Russo and Jamie Sikora, Tight bounds for antidistinguishability and circulant sets of pure quantum states, Quantum 9, 1622 (2025), arXiv:2311.17047v2 (29 January 2025). DOI: 10.22331/q-2025-02-04-1622. Section 6, “Tightness of these bounds”, printed and PDF pp. 16–17, especially the last paragraph on p. 17: “We still do not know whether or not Corollary 5.4 is tight when n ≥ 5.” This entry treats n ≥ 10.

## Definitions and assumptions

    A pure state is a unit vector in a finite-dimensional complex Euclidean space with its standard Hermitian inner product. A family $(\psi_i)_{i=0}^{n-1}$ is antidistinguishable if there exist positive semidefinite matrices $M_0,\ldots,M_{n-1}\in\mathbb C^{d\times d}$ such that
    
    $$\sum_{i=0}^{n-1}M_i=I_d,\qquad \psi_i^*M_i\psi_i=0\quad(0\le i<n).$$
    
    The margin may depend on $n$ and must be uniform over $d$ and the state family. The ambient dimension is arbitrary, and the Gram matrix need not be circulant. Since $c_n>0$ for $n\ge10$, positive margins in the absolute-overlap bound and the squared-overlap bound are equivalent by squaring and taking the positive square root.
