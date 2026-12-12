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
| DOC-0002 | [0002-divergence-of-proper-length-tail.pdf](../docs/0002-divergence-of-proper-length-tail.pdf) | [0002-divergence-of-proper-length-tail.tex](../docs/0002-divergence-of-proper-length-tail.tex) | `CosmologicalModel/Curve.lean`, `CosmologicalModel/Length.lean` | FORMALIZED |
| DOC-0003 | [0003-finite-proper-length-at-a-one.pdf](../docs/0003-finite-proper-length-at-a-one.pdf) | [0003-finite-proper-length-at-a-one.tex](../docs/0003-finite-proper-length-at-a-one.tex) | `CosmologicalModel/Curve.lean`, `CosmologicalModel/Length.lean` | FORMALIZED |

## DOC-0001 claim inventory

DOC-0001 is deliberately limited to the positive-branch curve and its local differential geometry. It does not claim a formal classification of the full improper-length integral, a three-dimensional spatial volume, or a solution of Einstein's equations.

| Claim ID | Claim | Lean declaration | Status |
|---|---|---|---|
| CURVE-001 | The manuscript's positive interior domain implies positive x and dimensionless variable u greater than one; at the boundary, u equals one. | `interior_domain_conditions`, `u_at_boundary` | FORMALIZED |
| CURVE-002 | The radicand is positive whenever the dimensionless variable u is greater than one. | `radicand_pos` | FORMALIZED |
| CURVE-003 | The radicand vanishes when the dimensionless variable u equals one. | `radicand_at_boundary` | FORMALIZED |
| CURVE-004 | Away from zero, the radicand derivative is one plus the reciprocal of u squared. | `radicand_hasDerivAt` | FORMALIZED |
| CURVE-005 | The original curve has the chain-rule derivative on the interior domain. | `curve_hasDerivAt` | FORMALIZED |
| CURVE-006 | The defining square-root expression equals the square root of u squared minus one, divided by the square root of u. | `curve_eq_sqrt_ratio` | FORMALIZED |
| CURVE-007 | On the positive branch, the derivative equals the square root of a times u squared plus one, divided by u times the square root of u squared minus one. | `curveDerivative_simplified` | FORMALIZED |
| CURVE-008 | The squared derivative equals a times the square of u squared plus one, divided by u squared times u squared minus one. | `curveDerivative_sq` | FORMALIZED |
| CURVE-009 | The exact identity for squared slope minus one holds. | `slopeSq_sub_one` | FORMALIZED |
| CURVE-010 | The curve is spacelike when a is at least one and u is greater than one. | `slopeSq_gt_one`, `curve_spacelike` | FORMALIZED |

## Separate analytic length development

The length module is part of the imported Lean project, but its results are not needed to certify DOC-0001. It is the next stage of the research.

| Claim ID | Claim | Lean declaration | Status |
|---|---|---|---|
| LENGTH-001 | The induced proper-length density is defined from the curve derivative. | `properLengthDensity` | FORMALIZED |
| LENGTH-002 | For a greater than one and u greater than one, the squared-slope excess is strictly greater than a minus one. | `slopeSq_sub_one_gt_a_sub_one` | FORMALIZED |
| LENGTH-003 | For a greater than one, the proper-length density is everywhere greater than the square root of a minus one on the interior domain. | `properLengthDensity_gt_const` | FORMALIZED |
| LENGTH-004 | For every a greater than one and every positive interior starting point, the truncated proper-length integral tends to positive infinity as its upper endpoint tends to infinity. This proves divergence of the full nonnegative curve length. | `properLength_integral_tendsto_atTop` | FORMALIZED |
| LENGTH-005 | At a equals one, the proper-length density is integrable over the entire open positive branch (1, infinity), so the total one-dimensional proper length is finite. | `properLengthDensity_one_integrableOn` | FORMALIZED |
| LENGTH-006 | The endpoint and tail comparison estimates establish integrable majorants near x = 1 and as x tends to infinity. | `properLengthDensity_one_le_endpoint_majorant`, `properLengthDensity_one_le_tail_majorant` | FORMALIZED |

The pointwise lower bound in LENGTH-003 is not, by itself, the theorem that the improper integral diverges. LENGTH-004 supplies the measure/integration argument for a greater than one: every interior tail has truncated integrals tending to positive infinity. For a = 1, LENGTH-005 proves integrability on the full open branch (1, infinity). Its proof uses the endpoint majorant in LENGTH-006 near x = 1 and the inverse-square majorant for x at least 2. Thus the one-dimensional finite/infinite proper-length classification is now fully formalized. This remains a one-dimensional curve result, not a three-dimensional spatial-volume or Einstein-equation result.


## DOC-0002 claim inventory

DOC-0002 is limited to the divergence of the proper-length contribution on every unbounded interior tail when the parameter is greater than one. Its graph is illustrative and is not used as proof. It makes no claim about the finite-length case a = 1 or about three-dimensional spatial volume.

| Claim ID | Claim | Lean declaration | Status |
|---|---|---|---|
| TAIL-001 | The induced proper-length density is defined from the derivative of the curve. | `properLengthDensity`, `curveDerivative_sq` | FORMALIZED |
| TAIL-002 | For a greater than one, the density is strictly greater than the positive constant sqrt(a minus one) throughout the interior domain. | `slopeSq_sub_one_gt_a_sub_one`, `properLengthDensity_gt_const` | FORMALIZED |
| TAIL-003 | The density is continuous on every closed interval contained in the interior domain. | `properLengthDensity_continuousOn` | FORMALIZED |
| TAIL-004 | On each such compact interval, the proper-length integral is bounded below by the constant-density integral. | `properLength_integral_lower_bound` | FORMALIZED |
| TAIL-005 | From every positive interior starting point, the truncated proper-length integral tends to positive infinity as its upper endpoint tends to infinity. | `properLength_integral_tendsto_atTop` | FORMALIZED |



## DOC-0003 claim inventory

DOC-0003 establishes the finite proper length of the critical curve at a = 1. Its statement is an integrability result for the induced one-dimensional density over the full open branch (1, infinity). The graph illustrates the endpoint and tail majorants; the proof uses the corresponding Lean inequalities and integrability theorem.

| Claim ID | Claim | Lean declaration | Status |
|---|---|---|---|
| FINITE-001 | At a = 1, the squared density is the rational expression with numerator three times x to the fourth power plus one and denominator x to the fourth power times x to the fourth power minus one, on the positive branch. | `properLengthDensity_one_sq` | FORMALIZED |
| FINITE-002 | Near x = 1, the density is bounded above by the inverse square root of x - 1. | `properLengthDensity_one_le_endpoint_majorant` | FORMALIZED |
| FINITE-003 | For x at least two, the density is bounded above by three divided by x squared. | `properLengthDensity_one_le_tail_majorant` | FORMALIZED |
| FINITE-004 | The density is integrable over the entire open branch (1, infinity). | `properLengthDensity_one_integrableOn` | FORMALIZED |


## Cosmological construction

| Claim ID | Claim | Status |
|---|---|---|
| SPACE-001 | An explicit three-dimensional spatial metric and its proper-volume form. | OPEN |
| SPACE-001a | The candidate torus-product scalar volume density, its vanishing at a = 1, its positive lower bound for a > 1, and its interior continuity. This does not yet prove that it is the determinant density of a globally defined Riemannian metric. | `SpatialVolume.spatialVolumeDensity`, `spatialVolumeDensity_one_eq_zero`, `spatialVolumeDensity_gt_const`, `spatialVolumeDensity_continuousOn` | PENDING CI |
| SPACE-002 | A rigorously defined family of spatial volumes (V(t)) with the proposed initial and later-time behavior. | OPEN |
| GR-001 | A four-dimensional Lorentzian metric extending the spatial slices. | OPEN |
| GR-002 | Einstein tensor and the required stress-energy tensor for that metric. | OPEN |
| GR-003 | Stress-energy conservation, regularity, and the relevant energy conditions. | OPEN |
| INITIAL-001 | A defined degenerate zero-volume initial slice and a mathematically admissible extension. | OPEN |

## Verification record

- Lean toolchain: `leanprover/lean4:v4.36.0`
- Mathlib revision: `v4.36.0`
- Verified source commit: `3df04b293c0d222107f2e802ab83015bdc6e435d`
- GitHub Actions run: [#48903813229 — successful full build](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/48903813229)
- The run passed the forbidden-placeholder scan and `lake build` for all 18,256 build jobs. In particular, `CosmologicalModel.Length` and the aggregate `CosmologicalModel` target built successfully, including both the a > 1 divergence theorem and the a = 1 integrability theorem.

The verification record is tied to the exact source commit above. Subsequent metadata-only changes may produce a newer repository commit; the proof sources themselves must continue to pass the same pinned build and placeholder scan.

## Exact verification rule

A claim is called **Lean-verified** only when its exact theorem, hypotheses, and dependencies are included in the imported project, the forbidden-placeholder scan passes, and the full pinned project builds successfully. A failed or pending run never counts as verification.
