# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Elizalde–Luo Table 4 conjecture for nonnesting permutations avoiding 1231, 1312, 2231 and 3221

## Original statement

    Let $\Lambda=\{1231,1312,2231,3221\}$, and let $c_n(\Lambda)$ count the size-$n$ nonnesting permutations that avoid every pattern in $\Lambda$. Prove or disprove the conjectured ordinary generating function.
    
    $$
    \sum_{n\ge 0} c_n(\Lambda)x^n
    =\frac{1-3x+2x^2}{(1-3x)(1-x-x^2)}.
    $$

## Source or original work

    Sergi Elizalde and Amya Luo, Pattern avoidance in nonnesting permutations, arXiv:2412.00336v6 (16 January 2026). DOI 10.48550/arXiv.2412.00336. Journal DOI 10.46298/dmtcs.14885. Section 4 (Further research), Table 4, fifth data row, {1231, 1312, 2231, 3221}, A099159. The authors report checking the Table 4 conjectures through n=8.

## Definitions and assumptions

    Here $n$ ranges over the nonnegative integers, and a size-$n$ word is a permutation of the multiset $\{1,1,2,2,\ldots,n,n\}$. A word contains a pattern if some subsequence has the same pairwise strict inequalities and equalities as the pattern. Positions in the subsequence need only be increasing. A nonnesting word avoids both $1221$ and $2112$. The empty word contributes $c_0=1$, and the series identity is formal over $\mathbb Z$.
