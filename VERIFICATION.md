# Verification and source guide

[Paper](erdos-910-i.pdf) · [Repository overview](README.md) · [Proof export and source distribution](downloads/justin-du-erdos-910i-source.zip?raw=true)

## Typesetting

Run the following commands from the repository root. The four vector figures are included.

```sh
cd paper
pdflatex -interaction=nonstopmode -halt-on-error main.tex
pdflatex -interaction=nonstopmode -halt-on-error main.tex
```

The bibliography is in `references.tex`. To regenerate them, run `python figures.py` with ReportLab installed, before running pdfLaTeX. The illustrations are schematic.

## Checking the source

With Git and elan available, run the following from the repository root. The first run needs access to the pinned dependencies and Mathlib cache.

```sh
cd formal
lake exe cache get
lake build
```

Lean 4.36.0 and Mathlib revision `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` are pinned. The combined main proof imports Mathlib modules. The additional real-line file imports the main proof. The two-file Lake project was built in a separate directory with local copies of the pinned dependencies. See `formal/evidence/bundle-build.txt`. The `.check` files contain the separate Lean runs. All reported dependencies on axioms are among `propext`, `Classical.choice` and `Quot.sound`.

The main declaration is `Answer910.negative`. The definition `Problem910.Question` can be compared with [the pinned question in Formal Conjectures](https://github.com/google-deepmind/formal-conjectures/blob/624d63efb4e81505fe1eb8615bb4e1da46daa367/FormalConjectures/ErdosProblems/910.lean#L51-L54). The separate check with the upstream imports is documented in `formal/evidence/comparison.txt` and the two `Upstream*.txt` files.

## Reading the formal development

The following are entry points by topic in `formal/Erdos910iFull.lean`. The order of the proof in the paper differs from the dependency order of the source. Search for the module names in the comment headers. Line numbers refer to the distributed file.

| Section | Topic | Source locations by module |
| --- | --- | --- |
| 1 | Question and witness | [Problem910](formal/Erdos910iFull.lean#L40), [Answer910](formal/Erdos910iFull.lean#L19149) |
| 2 | Coordinates, paths and directions | [Wood](formal/Erdos910iFull.lean#L1102), [TreeWays](formal/Erdos910iFull.lean#L2269), [TreeBasis](formal/Erdos910iFull.lean#L2794), [AddressLine](formal/Erdos910iFull.lean#L6565), [Grove](formal/Erdos910iFull.lean#L13153) |
| 3 | Motions and convergence in the height space | [Slide](formal/Erdos910iFull.lean#L16360), [PlaneGroup](formal/Erdos910iFull.lean#L16761), [CarryMetric](formal/Erdos910iFull.lean#L17592), [SafeLanding](formal/Erdos910iFull.lean#L18043) |
| 4 | Finite stops and compression | [Compression](formal/Erdos910iFull.lean#L6768), [Patterns](formal/Erdos910iFull.lean#L7821), [MixCoordinates](formal/Erdos910iFull.lean#L8682), [ThroughPrefix](formal/Erdos910iFull.lean#L9018) |
| 5 | Labelled line maps | [Forest](formal/Erdos910iFull.lean#L3499), [QFamily](formal/Erdos910iFull.lean#L4185), [Matching](formal/Erdos910iFull.lean#L4466) |
| 6 | Simultaneous assignment | [Digit](formal/Erdos910iFull.lean#L4690), [AddressSchedule](formal/Erdos910iFull.lean#L5067), [AddressPropagation](formal/Erdos910iFull.lean#L5787), [AllRequests](formal/Erdos910iFull.lean#L6439), [FullHeight](formal/Erdos910iFull.lean#L9840) |
| 7 | Connectedness and its converse | [Wall](formal/Erdos910iFull.lean#L9970), [Strips](formal/Erdos910iFull.lean#L10357), [LivingSeed](formal/Erdos910iFull.lean#L10554), [TraceCriterion](formal/Erdos910iFull.lean#L18427) |
| 8 | Correspondences along paths | [LogNeighborhood](formal/Erdos910iFull.lean#L10962), [CutLadder](formal/Erdos910iFull.lean#L11619), [TwoWay](formal/Erdos910iFull.lean#L12285), [Passage](formal/Erdos910iFull.lean#L12880) |
| 9 | Passing to the whole tree | [Graft](formal/Erdos910iFull.lean#L13684), [TreePlan](formal/Erdos910iFull.lean#L14651), [GroveAdd](formal/Erdos910iFull.lean#L15514), [StepBound](formal/Erdos910iFull.lean#L15780), [SequenceLimit](formal/Erdos910iFull.lean#L16010) |
| 10 | Dimension and embedding | [DimCut](formal/Erdos910iFull.lean#L70), [DimEmbedding](formal/Erdos910iFull.lean#L811), [DimConstruction](formal/Erdos910iFull.lean#L18351), [SmallDimension](formal/Erdos910iFull.lean#L18633) |
| 11 | Counting, fibres and deletions | [Count910](formal/Erdos910iFull.lean#L19171), [RationalSpace](formal/Erdos910iFull.lean#L19329), [Punctiform](formal/Erdos910iFull.lean#L19553), [Endpoints](formal/Erdos910iFull.lean#L19653), [Deletion](formal/Erdos910iFull.lean#L19926), [Partitions](formal/Erdos910iFull.lean#L20088) |
| 12 | Category | [ColorOrbit](formal/Erdos910iFull.lean#L18737), [WildLarge](formal/Erdos910iFull.lean#L18799), [NoBaire](formal/Erdos910iFull.lean#L18983) |

Theorem 6.6 and Corollary 6.7 have a separate verification in `formal/FreeLine.lean`. See `ZFC910.Digit.freeRealLine` and `ZFC910.Digit.simultaneousRealLine`. Section 12's comparison of alternative height choices and Sections 13–14 are mathematical arguments in the paper. They are outside the checked certificate.

## Replaying the certificate

Extract the [complete distribution](downloads/justin-du-erdos-910i-source.zip?raw=true) into a separate directory. It contains `Certificate16/`, containing a proof export in the Lean export format 3.1.0, a Nanoda configuration, dependency revisions and the corresponding licences. It covers the sixteen declarations listed in `formal/evidence/Erdos910iFull.check`, with their dependencies. The real-line addendum was checked separately after this export.

The archived run is recorded in `formal/evidence/report.txt`. It refers to the nine original source modules and their single-file combination. The Lean project in this repository uses the same combined file. The standalone Lake build and the archived checker runs are distinct checks. To repeat the latter, use compatible versions of the following programs from within `Certificate16/`. The checker binaries are external to the archive. The compressed distribution keeps the 153,324,469-byte proof export together with its configuration and licences.

```sh
leanchecker --from-export theorems.ndjson
leanchecker-paranoid --from-export theorems.ndjson
lean4lean --import theorems.ndjson
nanoda_bin nanoda.json
```

The printed theorem types are in `formal/evidence/nanoda_bin.txt`. The checksum of the exported proof is `260e938e6b438478760e5cc10da6d263f726f73a46c59bfebe4acbe1f4582f02` (SHA-256). To inspect archive integrity on a system with GNU coreutils, run `sha256sum -c SHA256SUMS` from the root of the extracted archive before rebuilding.

The paper is a research manuscript. The verification records describe the local computations and do not constitute peer review.
