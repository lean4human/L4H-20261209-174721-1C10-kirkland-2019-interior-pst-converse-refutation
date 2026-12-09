# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kirkland et al.’s converse for interior perfect state transfer on weighted paths

## Original statement

    For every such path and every interior vertex $j$ with $2\le j\le n-1$ and $j\ne n+1-j$, does perfect state transfer between $j$ and its reflected vertex $n+1-j$ at some time $t>0$ imply perfect state transfer between the endpoints $1$ and $n$ at some time $s>0$? The time $s$ may differ from $t$.
    
    The question allows eigenvectors of $H$ whose $j$-th coordinate is zero.

## Source or original work

    Steve Kirkland, Darian McLaren, Rajesh Pereira, Sarah Plosker, Xiaohong Zhang, Perfect quantum state transfer in weighted paths with potentials (loops) using orthogonal polynomials, arXiv:1708.03283v2 (22 March 2019). §2, printed and PDF p. 5, the open question immediately after Proposition 2.1, beginning “It is an open question if the converse holds”. The definition of perfect state transfer and the adjacency Hamiltonian are on p. 3, including equation (1).

## Definitions and assumptions

    Let $n\ge 4$. Label the vertices $1,\ldots,n$. The edge $\{k,k+1\}$ has weight $r_k>0$ for $1\le k<n$, and vertex $k$ has arbitrary potential $q_k\in\mathbb R$. The adjacency Hamiltonian $H$ has diagonal entries $H_{kk}=q_k$, off-diagonal entries $H_{k,k+1}=H_{k+1,k}=r_k$, and all other entries zero. Paths without potentials have $q_k=0$ for all $k$.
    
    For distinct vertices $a,b$ and a time $t>0$, perfect state transfer at time $t$ means $\left|(e^{\mathrm{i}tH})_{ab}\right|^2=1$.
