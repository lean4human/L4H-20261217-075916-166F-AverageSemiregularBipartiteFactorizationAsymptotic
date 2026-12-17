# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hasheminezhad and McKay’s conjecture on the average number of semiregular factorizations of a bipartite graph

## Original statement

    For each sufficiently large integer $n$, let $m=m(n)$ and $k=k(n)$. Prescribe positive factor densities $\lambda_1,\ldots,\lambda_k$ with total density $\lambda=\sum_{i=1}^{k}\lambda_i\le 1$. The densities may vary with $n$. Write $a_i=\lambda_i n$ and $b_i=\lambda_i m$ for the two degrees of factor $i$, and write $a=\sum_{i=1}^{k}a_i$ and $b=\sum_{i=1}^{k}b_i$.
    
    Choose a graph uniformly from the bipartite graphs on fixed labelled parts of sizes $m$ and $n$ having degree $a$ at every vertex of the first part and degree $b$ at every vertex of the second part. Let $A_n$ be the average number of ways to partition its edges into $k$ spanning semiregular subgraphs indexed by $i$, with degrees $a_i$ and $b_i$ on the two parts. The normalizer is
    
    $$
    Q(m,n;a_1,\ldots,a_k;b_1,\ldots,b_k)
    =
    \frac{
      \left(\dfrac{a!}{\prod_{i=1}^{k}a_i!}\right)^m
      \left(\dfrac{b!}{\prod_{i=1}^{k}b_i!}\right)^n
    }{
      \dfrac{(ma)!}{\prod_{i=1}^{k}(ma_i)!}
    }
    \left(1-\frac{1}{m}\right)^{(k-1)(m-1)/2}.
    $$
    
    The conjecture asserts that as $n\to\infty$, $A_n/Q(m,n;a_1,\ldots,a_k;b_1,\ldots,b_k)\to 1$.

## Source or original work

    Mahdieh Hasheminezhad and Brendan D. McKay, Factorisation of the complete bipartite graph into spanning semiregular factors, arXiv:2206.12793v2, 20 December 2022. Annals of Combinatorics 27 (2023), pp. 599–613. Conjecture 1.4, p. 3.

## Definitions and assumptions

    For all sufficiently large $n$, assume $2\le m\le n$, $1\le k$, and that for every $i$, both $a_i$ and $b_i$ are integers. In degree terms, for every $i$ we have $a_i>0$ and $ma_i=nb_i$, with $a\le n$. The asymptotic hypothesis is that as $n\to\infty$, $k/m\to 0$. The exponent $(k-1)(m-1)/2$ is real.
    
    When $k=1$, each support has exactly one factorization and the normalizer equals one. When $\lambda=1$, the only support is the complete bipartite graph and the same expanded formula applies.
