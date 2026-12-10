# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Global coalition graph universality (Anholcer et al., Problem 58)

## Original statement

    Is every finite simple undirected graph $H$ of order at least two isomorphic to the global coalition graph $\mathrm{GCG}(G,\pi)$ of some finite simple undirected graph $G$ of order at least two and some global coalition partition $\pi$ of $G$?

## Source or original work

    Marcin Anholcer, Nazli Besharati, Doost Ali Mojdeh, and Mohammad Reza Samadzadeh, Global coalitions in graphs, arXiv:2509.15386v4, 25 October 2026. §7, Problem 58, printed and PDF p. 29. See §1.1, pp. 2–3, for the graph conventions and Definitions 1–2.

## Definitions and assumptions

    All graphs are finite, simple, undirected, and of order at least two. A set $S\subseteq V(G)$ dominates $G$ if every vertex belongs to $S$ or has a neighbor in $S$. It is globally dominating if it dominates both $G$ and its loopless complement $\overline G$ on the same vertex set.
    
    Two disjoint sets $A,B\subseteq V(G)$ form a global coalition if neither is globally dominating and $A\cup B$ is globally dominating. A global coalition partition $\pi$ is a partition of $V(G)$ into nonempty blocks in which each block forms a global coalition with some distinct block of $\pi$. Any such partition is eligible, regardless of its number of blocks.
    
    The global coalition graph $\mathrm{GCG}(G,\pi)$ has the actual blocks of $\pi$ as vertices. Two blocks are adjacent exactly when they form a global coalition in $G$.
