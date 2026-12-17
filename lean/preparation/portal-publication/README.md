# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Quadratic edge lower bound for edge-critical chromatic graphs

## Original statement

    For integers $k\geq4$ and $n\geq k$, let $f_k(n)$ be the maximum number of edges in an $n$-vertex graph with chromatic number $k$ whose chromatic number drops when any edge is deleted. Is it true that $f_k(n)\gg_k n^2$ for every $k\geq4$? Equivalently, for each fixed $k\geq4$, do there exist $c_k>0$ and an integer $N_k\geq k$ such that
    $$f_k(n)\geq c_k n^2\qquad\text{for every integer }n\geq N_k?$$

## Source or original work

    Paul Erdős, Problems and results in chromatic graph theory (1969), §2, printed p. 28. Erdős Problems 917, question 1.

## Definitions and assumptions

    All graphs are finite, simple, and undirected. A graph qualifies if its chromatic number is exactly $k$ and deleting any one edge while retaining all vertices makes it $(k-1)$-colorable. Isolated vertices are allowed. For $n\geq k$, a complete graph on $k$ vertices with $n-k$ isolated vertices qualifies, so the maximum defining $f_k(n)$ exists at every such order. Asymptotic statements run over all sufficiently large integers $n$.
