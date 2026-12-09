# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Han–Zhang–Zhang's question on strong 1-resistance of the five-cycle graph state

## Original statement

    Let $C_5$ be the cycle on the vertices $\mathbb{Z}/5\mathbb{Z}$ with edges $\{i,i+1\}$. Its five-qubit graph state is
    $$
    |C_5\rangle=\frac{1}{\sqrt{32}}\sum_{x\in\{0,1\}^5}(-1)^{\sum_{i=0}^4 x_i x_{i+1}}|x\rangle,
    $$
    where the subscripts are taken modulo $5$. For a set $J$ of lost qubits, let $\rho_{\bar J}=\operatorname{Tr}_J(|C_5\rangle\langle C_5|)$.
    
    Is $|C_5\rangle$ strongly $1$-resistant? The proposition asks whether the initial state is genuinely multipartite entangled, every $\rho_{\bar J}$ with $|J|=1$ is genuinely multipartite entangled, and every $\rho_{\bar J}$ with $|J|=2$ is fully separable.

## Source or original work

    Zicheng Han, Wanchen Zhang, and Xiande Zhang, A five-qubit 1-resistant graph state and stabilizer marginal certificates, arXiv:2606.08561v1 (7 June 2026). §VIII, Discussion, p. 8, the first open question beginning “Several open problems remain”, specifically the C₅ clause with m = 1.

## Definitions and assumptions

    All local systems are qubits. A state is genuinely multipartite entangled if it is not biseparable. Biseparable states are finite convex mixtures of states that are products across nontrivial bipartitions, with the bipartition allowed to vary between terms. A fully separable state is a finite convex mixture of products of single-qubit density operators.
