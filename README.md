# A counterexample to Erdős Problem 910(i)

**Justin Du** · [Read the paper](erdos-910-i.pdf) · [Lean proof](formal/Erdos910iFull.lean#L19105-L19167) · [Verification guide](VERIFICATION.md)

[Erdős Problem 910(i)](https://www.erdosproblems.com/910) asks whether every nondegenerate connected Euclidean set contains a nondegenerate connected subset of a different homeomorphism type. Here, nondegenerate means having at least two points. **The answer is no.**

## The result

There is a connected set $X \subseteq \mathbb{R}^3$ with at least two points and small inductive dimension one such that

$$
\forall Y \subseteq X,\qquad
\bigl(Y\text{ is connected and } |Y|>1\bigr) \Longrightarrow Y \cong X.
$$

Both spaces carry the Euclidean subspace topology. The construction works in ZFC without the continuum hypothesis. The quantifier ranges over **all** subsets, with no regularity assumption.

The paper, [*Simultaneous Height Assignments on Trees and a Counterexample to Erdős Problem 910(i)*](erdos-910-i.pdf), constructs a single height assignment for continuum many interval correspondences. A back-and-forth construction then gives the required homeomorphisms. The example has exactly continuum many nondegenerate connected subsets. Every compact subset is totally disconnected, and the non-cut points form a dense copy of the rationals.

## Why was part (i) listed as solved?

In [his 1982 survey, p. 77](https://www.renyi.hu/~p_erdos/1982-33.pdf#page=19), Erdős credited Mary Ellen Rudin with counterexamples to both questions under the continuum hypothesis. The [Erdős Problems entry](https://www.erdosproblems.com/history/910) repeated that attribution.

[Rudin's 1958 paper (p. 15)](https://bibliotekanauki.pl/articles/1382985.pdf#page=1) explicitly addresses the conjecture on [p. 443 of Erdős's 1944 paper](https://www.renyi.hu/~p_erdos/1944-06.pdf#page=2). Assuming the continuum hypothesis, she constructed a connected planar set $M$ in which every nondegenerate connected subset $N$ omits at most countably many points of $M$.

For $M$ to answer the [homeomorphism question on p. 445](https://www.renyi.hu/~p_erdos/1944-06.pdf#page=4), now 910(i), every such $N$ must be homeomorphic to $M$. Rudin's paper does not establish this. Even deleting one endpoint from the compact interval $[0,1]$ can change its homeomorphism type by leaving the noncompact interval $(0,1]$.

## Check the proof

With Git and [elan](https://github.com/leanprover/elan) installed, run these commands from the repository root.

```sh
cd formal
lake exe cache get
lake build
```

The project pins Lean 4.36.0 and [Mathlib](https://github.com/leanprover-community/mathlib4/tree/fc4f59e577feb1a4956671bc04ac18aaaf8cd842). The [question and witness](formal/Erdos910iFull.lean#L40-L60) appear at the start of the main file. The [comparison record](formal/evidence/comparison.txt) documents the check against [Formal Conjectures](https://github.com/google-deepmind/formal-conjectures/blob/624d63efb4e81505fe1eb8615bb4e1da46daa367/FormalConjectures/ErdosProblems/910.lean#L51-L54).

| Result | Lean declaration |
| --- | --- |
| Three-dimensional example of small inductive dimension one | [`ZFC910.counterexample3_dimension`](formal/Erdos910iFull.lean#L19105) |
| Negation of the universal assertion | [`Answer910.negative`](formal/Erdos910iFull.lean#L19157) |
| Number of connected subsets and nested copies | [`Answer910.exact_size`](formal/Erdos910iFull.lean#L19311) |
| Compact subsets and paths | [`Answer910.punctiform`](formal/Erdos910iFull.lean#L19629) |
| Non-cut points, partitions and deletions | [`Answer910.hereditary`](formal/Erdos910iFull.lean#L20207) |
| Free action on a common dense $G_\delta$ subset of the line | [`ZFC910.Digit.freeRealLine`](formal/FreeLine.lean#L164) |

A [single export of sixteen declarations](formal/evidence/report.txt) was checked with leanchecker, leanchecker-paranoid, Lean4Lean and Nanoda. The real-line result was [checked separately](formal/evidence/FreeLine.check). The comparison of alternative height assignments in Section 12 and the arguments in Sections 13–14 are paper proofs. Section 15 describes the scope of verification and the use of OpenAI Codex in constructing the example, formalizing the proof and preparing the manuscript.

## Downloads

- [Paper (PDF)](erdos-910-i.pdf) and [editable LaTeX files](paper/main.tex)
- [LaTeX archive with all four vector figures](downloads/justin-du-erdos-910i-latex.zip?raw=true)
- [Complete distribution with the paper, Lean project, proof certificate and verification records](downloads/justin-du-erdos-910i-source.zip?raw=true)
- [SHA-256 checksums](SHA256SUMS) and [instructions for replaying the certificate](VERIFICATION.md#replaying-the-certificate)

## Original upload record

The [original README](https://github.com/zdoorr/erdos-910-i/blob/9cb9239c88c561c2c1eb0718dd45dc89b93a1a86/README.md) records **27 December 2026, 19:30 Beijing time (UTC+8)** as the upload time. The repository originally appeared under the name `a-small-observation`. Its commit history distinguishes the initial note from the later formal proofs.

| Beijing time (UTC+8) | Material | Original commit |
| --- | --- | --- |
| 2026-12-27 19:28:06 | First upload of the mathematical note | [`4428675`](https://github.com/zdoorr/erdos-910-i/commit/44286757e50c10cd78390a438f1a12d711c17560) |
| 2026-12-27 21:42:11 | Earlier Lean formalization in eleven-dimensional Euclidean space, preserved as [`verified.zip`](verified.zip?raw=true) | [`f7d41a6`](https://github.com/zdoorr/erdos-910-i/commit/f7d41a601e1b7be8266425c942384a2587bd8477) |
| 2026-12-28 00:20:10 | Earlier three-dimensional Lean 4.36 package | [`c8a6b6e`](https://github.com/zdoorr/erdos-910-i/commit/c8a6b6ed7425bc37e2f54154a1f97cc947251d1f) |
