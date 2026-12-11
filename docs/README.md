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

## DOC-0001 revision history

- **v1.1 — 12 December 2026:** Added a plotted comparison of the positive branches for the illustrative parameter values a = 1 and a = 2. Open circles identify the excluded lower boundary points. The figure is illustrative and does not expand the paper's Lean-formalized mathematical scope.
- **v1.0 — 11 December 2026:** Initial release covering the curve's domain, exact differentiation, and spacelike character.
