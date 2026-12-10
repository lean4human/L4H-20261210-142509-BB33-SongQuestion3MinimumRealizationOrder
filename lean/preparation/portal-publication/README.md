# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Song’s Question 3 on the minimum graph order for prescribed normalized transfer times

## Original statement

    Given a finite set $\Lambda\subset\mathbb{R}/\mathbb{Z}$ containing zero and satisfying condition (iv) of Theorem 1.1, what is the minimum order of a connected mixed graph realizing $\Lambda$ as the set of normalized transfer times of a complete PST class?
    
    Give a uniform exact rule for the minimum as a function of $\Lambda$. For every admissible input, show that a connected mixed graph of the returned order realizes exactly $\Lambda$ and that no connected mixed graph of smaller order does so.

## Source or original work

    Xingkun Song, Perfect state transfer on mixed graphs: complete classes and transfer times, arXiv:2610.08333v1 (6 October 2026), DOI 10.48550/arXiv.2610.08333. §8, Question 3, first sentence, HTML paragraph Thmquestion3.p1.1. Definitions in §§1–2 and Lemma 2.2. The realizability theorem is Theorem 1.1. The discussion immediately after Question 3 gives construction bounds.

## Definitions and assumptions

    All graphs are finite, simple and unweighted. Their order is the number of vertices, and connectivity is that of the underlying undirected graph. The Hermitian adjacency matrix $H$ has zero diagonal. An undirected edge $ab$ gives $H_{ab}=H_{ba}=1$, an arc $a\to b$ gives $H_{ab}=\mathrm{i}$ and $H_{ba}=-\mathrm{i}$, and a missing edge gives zero. Put $U_H(t)=\exp(-\mathrm{i}tH)$. Perfect state transfer (PST) from $a$ to $b$ at a real time $t$ means $U_H(t)e_a=\gamma e_b$ for some $|\gamma|=1$, equivalently $|U_H(t)_{ba}|=1$, where $e_a,e_b$ are standard basis vectors.
    
    A source $a$ is nonstationary when its eigenvalue support has at least two elements. It is periodic when it has a positive return to its own coordinate line, allowing a unit phase. Write $T$ for the least such positive return time. The complete PST class includes every vertex reached by PST from $a$ at any real time, including $a$. Singleton classes at nonstationary periodic sources are included. A realization requires equality with the entire set
    $$
    \Lambda=\bigl\{t/T+\mathbb{Z}\mid t\in\mathbb{R},\ \exists b\in V,\ |U_H(t)_{ba}|=1\bigr\}.
    $$
    Condition (iv) is $\cos(2\pi(x-y))\in\mathbb{Q}$ for all $x,y\in\Lambda$, evaluated on real representatives. The cosine is independent of those representatives. Theorem 1.1 supplies a connected oriented realization for every admissible $\Lambda$.
    
    The Lean target states the rule as a total computable function of a finite list of exact residue codes. A residue $x+\mathbb{Z}$ is encoded by $(p,q,b)$ with $p,q$ natural numbers, $q>0$, $\cos(2\pi x)+1=p/q$, and the Boolean $b$ true exactly when $\sin(2\pi x)\ge 0$. Each admissible $\Lambda$ admits such a list since $0\in\Lambda$ and condition (iv) gives rational cosine for each residue. The rule must return the same exact minimum for any lists decoding to the same admissible set.
