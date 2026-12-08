# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Milne–Jennings–Jevtic–Rudolph Conjecture 2 on the fully entangled fraction

## Original statement

    For every two-qubit density matrix $\rho$, let $c(\rho)=\lVert\vec c(\rho)\rVert_2$ be the Euclidean length of the centre of Alice's steering ellipsoid. The fully entangled fraction is
    \[
    f(\rho)=\max_{\lvert\phi\rangle}\langle\phi\lvert\rho\rvert\phi\rangle,
    \]
    where the maximum is over unit vectors whose two reduced density matrices are both $I_2/2$.
    
    Prove or disprove that $f(\rho)\le 1-c(\rho)/2$ for all $\rho$ and that the bound is sharp at every centre length. Precisely, for every real $t\in[0,1]$ there is a two-qubit density matrix $\rho$ with $c(\rho)=t$ and $f(\rho)=1-t/2$.

## Source or original work

    Antony Milne, David Jennings, Sania Jevtic and Terry Rudolph, Quantum correlations of two-qubit states with one maximally mixed marginal, Phys. Rev. A 90, 024302 (2014), arXiv:1404.3951v2, DOI 10.1103/PhysRevA.90.024302. §V, Conjecture 2 (p. 4), with the definition of the fully entangled fraction in §III (p. 2).

## Definitions and assumptions

    The state $\rho$ is a positive semidefinite $4\times4$ complex matrix with trace one. Let $\boldsymbol a$ and $\boldsymbol b$ be the Bloch vectors of Alice's and Bob's marginals, and let $T_{ij}=\operatorname{tr}(\rho(\sigma_i\otimes\sigma_j))$ with Pauli matrices $\sigma_i$. The centre is $\vec c=(\boldsymbol a-T\boldsymbol b)/(1-\lVert\boldsymbol b\rVert_2^2)$ if $\lVert\boldsymbol b\rVert_2<1$. If $\lVert\boldsymbol b\rVert_2=1$, the ellipsoid is the single point $\boldsymbol a$ and $\vec c=\boldsymbol a$.
