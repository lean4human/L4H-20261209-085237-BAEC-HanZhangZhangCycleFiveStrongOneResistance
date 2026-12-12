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

    Zicheng Han, Wanchen Zhang, and Xiande Zhang, A five-qubit 1-resistant graph state and stabilizer marginal certificates, arXiv:2606.08561v1 (7 June 2026). Section Eight, Discussion, page eight, the five-cycle clause with loss parameter one in the first question of the paragraph beginning “Several open problems remain”.

## Definitions and assumptions

    All local systems are qubits. A state is genuinely multipartite entangled if it is not biseparable. Biseparable states are finite convex mixtures of states that are products across nontrivial bipartitions, with the bipartition allowed to vary between terms. A fully separable state is a finite convex mixture of products of single-qubit density operators.

## Source attribution

Authors: Zicheng Han, Wanchen Zhang, Xiande Zhang

Location: ArXiv preprint 2606.08561, version one. Section Eight, Discussion, page eight, the five-cycle clause with loss parameter one in the paragraph beginning “Several open problems remain”. See the unnumbered controlled Z preparation in Section Five on page four and Theorem One on page five.

Zicheng Han, Wanchen Zhang, and Xiande Zhang posed the five-cycle strong-resistance question in Section Eight. Their Theorem One proves ordinary one-resistance, including full separability after every two-qubit loss. Wanchen Zhang, Zicheng Han, Fei Shi, and Xiande Zhang define strong resistance in their 2025 paper. The fixed Trureturing theorem proves genuine multipartite entanglement of the initial state and of every marginal after one qubit is lost, and full separability of every marginal after two qubits are lost.

Previous manuscript commit: `db9cfe21360166bafe220d9d1c8e7dab1d446132`

## 中文题面

设 $C_5$ 是顶点集为 $\mathbb{Z}/5\mathbb{Z}$、边为 $\{i,i+1\}$ 的五环图。其五量子比特图态为
$$
|C_5\rangle=\frac{1}{\sqrt{32}}\sum_{x\in\{0,1\}^5}(-1)^{\sum_{i=0}^4 x_i x_{i+1}}|x\rangle,
$$
其中下标按模 $5$ 计算。设 $J$ 为丢失的量子比特集合，记 $\rho_{\bar J}=\operatorname{Tr}_J(|C_5\rangle\langle C_5|)$。

问 $|C_5\rangle$ 是否具有强 $1$-抗性，即初态具有真正多体纠缠，且对任意 $|J|=1$ 的 $J$，$\rho_{\bar J}$ 仍具有真正多体纠缠，并且对任意 $|J|=2$ 的 $J$，$\rho_{\bar J}$ 都完全可分。

## 中文来源说明

Zicheng Han、Wanchen Zhang 与 Xiande Zhang，《A five-qubit 1-resistant graph state and stabilizer marginal certificates》，arXiv:2606.08561v1（2026 年 6 月 7 日）。 第八页第八节（讨论），以“Several open problems remain”开头的段落中，第一问关于丢失参数为一的五环图态的子问。
