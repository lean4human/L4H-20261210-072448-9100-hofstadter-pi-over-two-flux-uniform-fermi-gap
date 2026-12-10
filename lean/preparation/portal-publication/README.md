# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Uniform Fermi gap in the π/2-flux Hofstadter model

## Original statement

    For $\mathbf k=(k_1,k_2)\in\mathbb R^2$ and $m\in\mathbb R$, put $d=2+m$. Consider the Bloch Hamiltonian of the $\pi/2$-flux Hofstadter model with staggered potential.
    
    $$
    H(\mathbf k;m)=-\begin{pmatrix}
    d & 1-i e^{2ik_1} & 1-i e^{2ik_2} & 0\\
    1+i e^{-2ik_1} & 0 & 0 & -i+e^{2ik_2}\\
    1+i e^{-2ik_2} & 0 & 0 & 1+i e^{2ik_1}\\
    0 & i+e^{-2ik_2} & 1-i e^{-2ik_1} & -d
    \end{pmatrix}.
    $$
    
    Let $\lambda_1(\mathbf k;m)\leq\cdots\leq\lambda_4(\mathbf k;m)$ be its eigenvalues in increasing order, counted with multiplicity. Put $\mathbf k_F=(\pi/4,\pi/4)$ and $\mu=\lambda_3(\mathbf k_F;0)$. Prove that $\lambda_4(\mathbf k_F;0)=\mu$ and that for every $m\in[-2,2]\setminus\{0\}$ there exists a $\delta>0$ such that
    
    $$
    \mu+\delta\leq\lambda_4(\mathbf k;m),\qquad
    \lambda_3(\mathbf k;m)\leq\mu-\delta
    \qquad\text{for all }\mathbf k\in\mathbb R^2.
    $$

## Source or original work

    Simone Fabbri, Giovanna Marcelli, Alessandro Giuliani, The conductivity matrix at the topological phase transition, arXiv:2609.03832v1 (2026). DOI 10.48550/arXiv.2609.03832. §3.1, printed and PDF pp. 13–14. Eq. (3.3), the mass and Fermi energy definitions, and the paragraph beginning “In the MathematicaNotebook1.nb sheet we provide numerical evidence”.

## Definitions and assumptions

    The momentum ranges over the periodic extension of the Brillouin zone. The gap $\delta$ may depend on $m$ and is uniform over momentum at that mass.
