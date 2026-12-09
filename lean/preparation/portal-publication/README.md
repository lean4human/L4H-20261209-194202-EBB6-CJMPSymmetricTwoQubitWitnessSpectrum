# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Champagne–Johnston–MacDonald–Pipes conjecture on symmetric two-qubit entanglement witness spectra

## Original statement

    For every real triple $\mu_1\ge\mu_2\ge\mu_3$, determine whether a symmetric two-qubit entanglement witness on $\mathbb{C}^2\vee\mathbb{C}^2$ with eigenvalues $\mu_1,\mu_2,\mu_3$, counted with multiplicity, exists if and only if
    
    $$\mu_2\ge 0,\qquad \mu_3\ge-\sqrt{\mu_1\mu_2}.$$

## Source or original work

    Gabriel Champagne, Nathaniel Johnston, Mitchell MacDonald, and Logan Pipes. Spectral properties of symmetric quantum states and symmetric entanglement witnesses. arXiv:2108.10405v1 (2021). Linear Algebra and its Applications 649 (2022), 273–300. DOI 10.1016/j.laa.2022.05.004. The exact spectrum conjecture appears in §6(c), arXiv v1 p. 20, and the paragraph after Theorem 3 in §5, p. 14.

## Definitions and assumptions

    A symmetric entanglement witness is a Hermitian operator $W$ on the symmetric subspace $\mathbb{C}^2\vee\mathbb{C}^2$ with $(v\otimes v)^*W(v\otimes v)\ge 0$ for every $v\in\mathbb{C}^2$. This definition includes positive semidefinite operators. In the orthonormal basis $e_0\otimes e_0,\ (e_0\otimes e_1+e_1\otimes e_0)/\sqrt{2},\ e_1\otimes e_1$, the vector $v\otimes v$ has coordinates $(v_0^2,\sqrt{2}\,v_0v_1,v_1^2)$. Under $\mu_2\ge 0$, the ordering ensures $\mu_1\mu_2\ge 0$, and $\sqrt{\mu_1\mu_2}$ is the nonnegative real square root.
