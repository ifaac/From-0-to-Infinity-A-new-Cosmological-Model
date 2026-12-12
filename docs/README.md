# Research documents

Place each source PDF here unchanged. Preserve the editable TeX source beside it. PDFs are built from the committed TeX sources by the `Build mathematical notes` GitHub Actions workflow.

## DOC-0001 — The Proposed Spacelike Curve

- PDF: [0001-proposed-spacelike-curve.pdf](0001-proposed-spacelike-curve.pdf)
- TeX source: [0001-proposed-spacelike-curve.tex](0001-proposed-spacelike-curve.tex)
- Lean module: [CosmologicalModel/Curve.lean](../lean/CosmologicalModel/Curve.lean)
- Scope: domain and radicand, differentiability, derivative formula, squared-slope identity, spacelike character.
- Excluded from this document's formalized scope: convergence/divergence of the full improper-length integral, three-dimensional spatial volume, and Einstein-field-equation consistency.

Each PDF is assigned a document ID and a claim-by-claim entry in `../lean/FORMALIZATION_STATUS.md`.

A PDF is not itself a Lean proof. Every mathematical statement claimed as established must be transcribed into Lean, with all definitions, assumptions, domains, endpoint conditions, limits, and dependencies explicit. The ledger must distinguish fully formalized claims from partial, conditional, numerical, cited, and open claims.

Do not replace an original PDF silently. New revisions receive a new version record and are compared against the prior source.


## DOC-0002 — Divergence of the Proper-Length Tail

- PDF: [0002-divergence-of-proper-length-tail.pdf](0002-divergence-of-proper-length-tail.pdf)
- TeX source: [0002-divergence-of-proper-length-tail.tex](0002-divergence-of-proper-length-tail.tex)
- Lean module: [CosmologicalModel/Length.lean](../lean/CosmologicalModel/Length.lean)
- Scope: positive lower bound for the length density, continuity and integrability on compact interior intervals, finite-interval comparison, and divergence of every unbounded interior tail when a > 1.
- Excluded: finite total length when a = 1, three-dimensional spatial volume, and Einstein-field-equation consistency.
- Formal verification: [Lean CI run #48899546188](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/48899546188) passed on source commit `b25699e62912250bdd867ac5ebf29d58b6adb267`.


## DOC-0003 — Finite Proper Length at the Critical Parameter a = 1

- PDF: [0003-finite-proper-length-at-a-one.pdf](0003-finite-proper-length-at-a-one.pdf)
- TeX source: [0003-finite-proper-length-at-a-one.tex](0003-finite-proper-length-at-a-one.tex)
- Lean module: [CosmologicalModel/Length.lean](../lean/CosmologicalModel/Length.lean)
- Scope: exact density-square identity, endpoint and tail majorants, and integrability of the proper-length density over the full positive branch.
- Formal verification: [Lean CI run #48903813229](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/48903813229) passed on source commit `3df04b293c0d222107f2e802ab83015bdc6e435d`.


## DOC-0004 — Candidate Spatial Coordinate Metric and Zero-to-Infinite Cutoff Volume

- PDF: [0004-candidate-spatial-coordinate-volume.pdf](0004-candidate-spatial-coordinate-volume.pdf)
- TeX source: [0004-candidate-spatial-coordinate-volume.tex](0004-candidate-spatial-coordinate-volume.tex)
- Lean module: [CosmologicalModel/SpatialVolume.lean](../lean/CosmologicalModel/SpatialVolume.lean)
- Scope: local product-coordinate metric matrix, determinant-derived density, positive-time definiteness, initial degeneracy, torus coordinate-area factor, and the zero-to-infinite finite-cutoff coordinate-volume theorem.
- Explicit exclusions: global torus quotient atlas and Riemannian volume measure; Lorentzian spacetime extension; Einstein tensor and stress-energy consistency.
- Formal verification: [Lean CI run #48906945394](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/48906945394) passed on source commit `9966a55465968f6d90182b9685e9da5616f83ba4`.

## DOC-0001 revision history

- **v1.1 — 12 December 2026:** Added a plotted comparison of the positive branches for the illustrative parameter values a = 1 and a = 2. Open circles identify the excluded lower boundary points. The figure is illustrative and does not expand the paper's Lean-formalized mathematical scope.
- **v1.0 — 11 December 2026:** Initial release covering the curve's domain, exact differentiation, and spacelike character.

## DOC-0002 revision history

- **v1.0 — 12 December 2026:** First release. The interior-tail divergence theorem is Lean-verified for every a > 1; the a = 1 finite-length case remains open.

## DOC-0003 revision history

- **v1.0 — 12 December 2026:** First release. The endpoint and tail estimates and integrability over the full critical branch a = 1 are Lean-verified.

## DOC-0004 revision history

- **v1.0 — 12 December 2026:** First release. The product-coordinate metric determinant and the zero-to-infinite truncated coordinate-volume classification are Lean-verified. Global manifold and spacetime claims remain open.
