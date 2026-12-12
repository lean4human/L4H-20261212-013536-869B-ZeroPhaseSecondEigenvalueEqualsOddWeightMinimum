# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Wong–Bravyi–Gosset–Liu Conjecture 2 on the Odd-Weight Spectrum at Zero Phase

## Original statement

    Define the unnormalized two-qubit state $\lvert\phi_s\rangle=\lvert 00\rangle+s\lvert 11\rangle$. The EPR-like Hamiltonian of the graph is
    
    $$H_s=-\sum_{\{i,j\}\in E}(\lvert\phi_s\rangle\langle\phi_s\rvert)_{i,j}.$$
    
    Each summand acts by the indicated two-qubit operator on vertices $i$ and $j$ and by the identity on every other vertex. Let $\mathcal H_{\mathrm{odd}}$ be the span of the computational basis vectors whose bit strings have an odd number of ones. The operator $H_s$ preserves this subspace because its off-diagonal entries change two bits. With the full-space eigenvalues ordered increasingly and counted with multiplicity, decide whether, for every graph and parameter in the stated range,
    
    $$\lambda_2(H_s)=\lambda_{\min}\!\bigl(H_s\vert_{\mathcal H_{\mathrm{odd}}}\bigr).$$

## Source or original work

    Benjamin Wong, Sergey Bravyi, David Gosset and Yinchen Liu, Lee-Yang tensors and Hamiltonian complexity, first preprint version, 2026. Conjecture Two in Section Five, Subsection Five, on page twenty-four.

## Definitions and assumptions

    Let $G=(V,E)$ be any finite connected simple undirected graph on $n\ge 2$ vertices, with one qubit at each vertex. Let $s$ be any real number with $0\le s<1$. Every edge has phase zero and contributes once to the sum.
