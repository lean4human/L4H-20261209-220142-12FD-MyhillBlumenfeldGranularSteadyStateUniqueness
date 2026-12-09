# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Myhill–Blumenfeld conjecture on uniqueness of physical steady states in two-dimensional granular systems

## Original statement

    For every integer $C\ge 3$ and every choice of strictly positive, time-independent merging and splitting rates for the admissible processes, the cell-order dynamics of a two-dimensional granular system has exactly one physical steady state $Q=(Q_3,\ldots,Q_C)$.

## Source or original work

    Alex D. C. Myhill and Raphael Blumenfeld, “Steady states of two-dimensional granular systems are unique, stable, and sometimes satisfy detailed balance”, J. Phys. A: Math. Theor. 56, 345001 (2023), doi:10.1088/1751-8121/ace56d, arXiv:2306.10526v2. §I.D, p. 4, paragraph beginning “Based on these investigations”. Restated in §III, p. 5.

## Definitions and assumptions

    A cell is a void bounded by particles in contact. Its order is the number of particles in its boundary. Write $Q_k$ for the fraction of cells of order $k$. Count each admissible pair of orders once.
    $$
    J_C=\{(i,j)\in\mathbb{Z}^2:3\le i\le j,\ i+j-2\le C\}.
    $$
    
    For $(i,j)\in J_C$, the rate $p_{i,j}$ is for merging the two cells into a cell of order $i+j-2$, and $q_{i,j}$ is the reverse splitting rate. The net flux is
    $$
    \eta_{i,j}(Q)=p_{i,j}Q_iQ_j-q_{i,j}Q_{i+j-2}\qquad ((i,j)\in J_C).
    $$
    Extend $\eta$ symmetrically to the reversed pair of indices. Let $\delta_{a,b}$ be the Kronecker delta. Use Eq. (1) in the net-flux notation of §I.A and Eq. (2). The loss sum uses $\eta_{k,i-k+2}(Q)$, whose splitting term is $q_{k,i-k+2}Q_i$.
    $$
    \begin{aligned}
    \dot Q_k={}&\frac12\sum_{i=3}^{k-1}
     (1+\delta_{i,k-i+2})\eta_{i,k-i+2}(Q)\\
    &-\sum_{i=k+1}^{C}
     (1+\delta_{i,2k-2})\eta_{k,i-k+2}(Q)
     +Q_k\sum_{(i,j)\in J_C}\eta_{i,j}(Q).
    \end{aligned}
    $$
    
    A physical state has real $Q_k>0$ for all $3\le k\le C$ and $\sum_{k=3}^C Q_k=1$. It is a steady state if the full right-hand side vanishes for each $k=3,\ldots,C$. The conjecture covers steady states with and without detailed balance.
