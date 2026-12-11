# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Inherent two-rooted trees without the CCS property

## Original statement

    Does there exist a two-rooted tree $(H,s,t)$ that is inherent in the not necessarily induced sense and fails the connected complement or simplicial property (CCS)? Equivalently, does there exist such an inherent tree with a connected host graph $G$ that contains a copy of $H$, in which every rooted copy admits an extension and the complement of the vertex set of every copy induces a disconnected graph?

## Source or original work

    Vladimir Gurvich, Matjaž Krnc, Martin Milanič, and Mikhail Vyalyi, Non-induced inherent graphs, first arXiv version, Section Eight, Question Eight dot Three, printed page twenty-five.

## Definitions and assumptions

    All graphs are finite and simple. A two-rooted tree is a tree $H$ with specified roots $s,t\in V(H)$ in the order $d_H(s)\le d_H(t)$. The roots may coincide.
    
    A copy in a host $G$ is represented by an injective adjacency-preserving map $f\colon V(H)\to V(G)$, with roots $f(s)$ and $f(t)$. Put $S=f(V(H))$. An extension of this copy uses distinct vertices $x,y\in V(G)\setminus S$ such that $f(s)x,f(t)y\in E(G)$. The extension is closable if $G[V(G)\setminus S]$ contains an $x$–$y$ path. A copy is avoidable if every extension is closable and simplicial if it has no extension.
    
    The rooted tree is inherent if every host containing a copy of $H$ contains an avoidable rooted copy. A host is smooth for $(H,s,t)$ if it is connected, contains a copy of $H$, and has no simplicial rooted copy. The rooted tree is CCS if every host smooth for $(H,s,t)$ contains a copy of $H$ whose vertex complement induces a connected graph.
