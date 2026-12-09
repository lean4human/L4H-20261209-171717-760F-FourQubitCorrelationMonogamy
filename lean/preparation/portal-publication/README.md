# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cheng–Milne–Hall–Wiseman’s four-qubit pair-correlation monogamy conjecture

## Original statement

    Prove that every pure four-qubit state satisfies the following bound on its pairwise spin correlations.
    
    $$
    \operatorname{Tr}(T_{AB}T_{AB}^{\top}) + \operatorname{Tr}(T_{AC}T_{AC}^{\top}) + \operatorname{Tr}(T_{AD}T_{AD}^{\top}) \le 3.
    $$

## Source or original work

    Shuming Cheng, Antony Milne, Michael J. W. Hall, and Howard M. Wiseman, “Volume monogamy of quantum steering ellipsoids for multi-qubit systems,” Physical Review A 94, 042105 (2016), DOI 10.1103/PhysRevA.94.042105, arXiv:1606.02390v2. § III C, p. 6, Eq. (36), in the paragraph beginning “Finally, we conjecture that inequality (35) generalises”. The conjecture is restated in § V, p. 8.

## Definitions and assumptions

    Let $|\psi\rangle$ be a unit vector in $(\mathbb{C}^2)^{\otimes 4}$, with qubits labeled $A,B,C,D$. For each $X\in\{B,C,D\}$, let $\rho_{AX}$ be the reduced density matrix of $|\psi\rangle\langle\psi|$ obtained by tracing out the other two qubits. With the Pauli matrices $\sigma_1,\sigma_2,\sigma_3$ in the order $x,y,z$, define the real correlation matrix by $(T_{AX})_{ij} = \operatorname{Tr}\bigl(\rho_{AX}(\sigma_i \otimes \sigma_j)\bigr)$ for $i,j\in\{1,2,3\}$. Thus $\operatorname{Tr}(T_{AX}T_{AX}^{\top}) = \sum_{i,j=1}^{3}(T_{AX})_{ij}^{2}$.
