# Lean formalization status

## Acceptance standard

A PDF result is marked **FORMALIZED** only when:

1. Its exact mathematical statements, definitions, and hypotheses are represented in Lean.
2. The complete proof is checked, including differentiability, domain restrictions, endpoint behavior, and every limit argument used by the document.
3. Physical interpretation is kept separate from mathematical theorems. A claimed spacetime solution additionally requires verification of the metric, curvature, Einstein tensor, stress-energy tensor, conservation laws, and relevant energy conditions.
4. The Lean modules contain no `sorry`, `admit`, or user-defined axioms.
5. The full pinned project passes `lake build` and the CI placeholder scan.

A successful build proves only declarations imported by the project. It does not certify a PDF merely because related lemmas compile.

## Status vocabulary

- **NOT FORMALIZED** — no complete Lean derivation.
- **PARTIAL** — some relevant statements are formalized, but at least one established claim remains outside Lean.
- **CONDITIONAL** — the complete implication is proved under explicit theorem hypotheses; this does not prove those hypotheses.
- **NUMERICAL** — supported by reproducible computation, not a general proof.
- **OPEN** — an unresolved target, conjecture, or physical interpretation.
- **FORMALIZED** — every established mathematical claim in the document meets the acceptance standard.

## Document inventory

| Document ID | Source PDF | TeX/source | Lean modules | Overall status |
|---|---|---|---|---|
| DOC-0001 | [0001-proposed-spacelike-curve.pdf](../docs/0001-proposed-spacelike-curve.pdf) | [0001-proposed-spacelike-curve.tex](../docs/0001-proposed-spacelike-curve.tex) | `CosmologicalModel/Curve.lean` | FORMALIZED |

## DOC-0001 claim inventory

DOC-0001 is deliberately limited to the positive-branch curve and its local differential geometry. It does not claim a formal classification of the full improper-length integral, a three-dimensional spatial volume, or a solution of Einstein's equations.

| Claim ID | Claim | Lean declaration | Status |
|---|---|---|---|
| CURVE-001 | The manuscript's interior domain (x>1/\sqrt a), with (a>0), implies (x>0) and (u=ax^2>1); the boundary has (u=1). | `interior_domain_conditions`, `u_at_boundary` | FORMALIZED |
| CURVE-002 | The radicand is positive for (u>1). | `radicand_pos` | FORMALIZED |
| CURVE-003 | The radicand vanishes at (u=1). | `radicand_at_boundary` | FORMALIZED |
| CURVE-004 | The radicand derivative is (1+u^{-2}) away from zero. | `radicand_hasDerivAt` | FORMALIZED |
| CURVE-005 | The original curve has the chain-rule derivative on the interior domain. | `curve_hasDerivAt` | FORMALIZED |
| CURVE-006 | The defining square-root expression equals (sqrt{u^2-1}/sqrt u). | `curve_eq_sqrt_ratio` | FORMALIZED |
| CURVE-007 | On the positive branch, the derivative equals (sqrt a,(u^2+1)/(usqrt{u^2-1})). | `curveDerivative_simplified` | FORMALIZED |
| CURVE-008 | The squared derivative equals (a(u^2+1)^2/[u^2(u^2-1)]). | `curveDerivative_sq` | FORMALIZED |
| CURVE-009 | The exact identity for squared slope minus one holds. | `slopeSq_sub_one` | FORMALIZED |
| CURVE-010 | The curve is spacelike for (a\geq1) and (u>1). | `slopeSq_gt_one`, `curve_spacelike` | FORMALIZED |

## Separate analytic length development

The length module is part of the imported Lean project, but its results are not needed to certify DOC-0001. It is the next stage of the research.

| Claim ID | Claim | Lean declaration | Status |
|---|---|---|---|
| LENGTH-001 | The induced proper-length density is defined from the curve derivative. | `properLengthDensity` | FORMALIZED |
| LENGTH-002 | For (a>1) and (u>1), the squared-slope excess is strictly greater than (a-1). | `slopeSq_sub_one_gt_a_sub_one` | FORMALIZED |
| LENGTH-003 | For (a>1), the proper-length density is everywhere greater than (sqrt{a-1}) on the interior domain. | `properLengthDensity_gt_const` | FORMALIZED |
| LENGTH-004 | The full improper-length integral diverges for (a>1). | Pending | OPEN |
| LENGTH-005 | The full improper-length integral is finite for (a=1), including the lower endpoint. | Pending | OPEN |
| LENGTH-006 | The endpoint and tail comparison estimates required for the integral classification. | Pending | OPEN |

The pointwise lower bound in LENGTH-003 is not, by itself, the theorem that the improper integral diverges. The measure/integration argument remains to be formalized. Likewise, the finite (a=1) result requires both a lower-endpoint integrability proof and a tail integrability proof.

## Cosmological construction

| Claim ID | Claim | Status |
|---|---|---|
| SPACE-001 | An explicit three-dimensional spatial metric and its proper-volume form. | OPEN |
| SPACE-002 | A rigorously defined family of spatial volumes (V(t)) with the proposed initial and later-time behavior. | OPEN |
| GR-001 | A four-dimensional Lorentzian metric extending the spatial slices. | OPEN |
| GR-002 | Einstein tensor and the required stress-energy tensor for that metric. | OPEN |
| GR-003 | Stress-energy conservation, regularity, and the relevant energy conditions. | OPEN |
| INITIAL-001 | A defined degenerate zero-volume initial slice and a mathematically admissible extension. | OPEN |

## Verification record

- Lean toolchain: `leanprover/lean4:v4.36.0`
- Mathlib revision: `v4.36.0`
- Verified source commit: `ac4b68075139a967ee2410c3613083fadeb995cd`
- GitHub Actions run: [#48886617051 — successful full build](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/48886617051)
- The run passed the forbidden-placeholder scan and `lake build` for all 18,254 build jobs.

The verification record is tied to the exact source commit above. Subsequent metadata-only changes may produce a newer repository commit; the proof sources themselves must continue to pass the same pinned build and placeholder scan.

## Exact verification rule

A claim is called **Lean-verified** only when its exact theorem, hypotheses, and dependencies are included in the imported project, the forbidden-placeholder scan passes, and the full pinned project builds successfully. A failed or pending run never counts as verification.
