# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Do mutually orthogonal cellular automata always give a binary orthogonal array of strength at least three?

## Original statement

    For the automata in the assumptions below, form the binary array $A$ with one row for every input $x\in\mathbb F_2^{2b}$. Index the $kb$ columns by $(i,j)$, with one column for each output position $j$ of each automaton $F_i$. Set
    $$A_{x,(i,j)}=F_i(x)_j.$$
    
    Does $A$ always have strength at least three? That is, for any three distinct columns, does each pattern $v\in\mathbb F_2^3$ occur in exactly $2^{2b}/2^3$ rows of their projection? If $kb<3$, the three-column condition is vacuous.

## Source or original work

    Luca Mariot and Luca Manzoni, Building Correlation Immune Functions from Sets of Mutually Orthogonal Cellular Automata, arXiv:2207.08280v1 (2022), Section 5, page 12.

## Definitions and assumptions

    Let $b\ge 1$ be an integer and let $k\in\mathbb N$. Work over $\mathbb F_2$ with coordinates indexed from zero. For each $0\le i<k$, let $f_i\colon\mathbb F_2^{b+1}\to\mathbb F_2$ be a bipermutive local rule of diameter $d=b+1$. Thus there is a map $\phi_i\colon\mathbb F_2^{b-1}\to\mathbb F_2$ such that
    $$f_i(y_0,\ldots,y_b)=y_0+\phi_i(y_1,\ldots,y_{b-1})+y_b.$$
    Define the no-boundary cellular automaton by
    $$F_i\colon\mathbb F_2^{2b}\to\mathbb F_2^b,\qquad F_i(x)_j=f_i(x_j,\ldots,x_{j+b})\quad(0\le j<b).$$
    Assume the automata are pairwise orthogonal. For every $i\ne h$, the map $x\mapsto(F_i(x),F_h(x))$ is injective on $\mathbb F_2^{2b}$. Splitting $x$ into its two halves gives the row and column indices of the two superposed Latin squares.
