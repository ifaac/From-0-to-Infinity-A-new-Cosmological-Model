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
| DOC-0004 | [0004-candidate-spatial-coordinate-volume.pdf](../docs/0004-candidate-spatial-coordinate-volume.pdf) | [0004-candidate-spatial-coordinate-volume.tex](../docs/0004-candidate-spatial-coordinate-volume.tex) | `CosmologicalModel/Curve.lean`, `CosmologicalModel/Length.lean`, `CosmologicalModel/SpatialVolume.lean` | PARTIAL |
| DOC-0005 | [0005-candidate-spacetime-coordinate-metric.pdf](../docs/0005-candidate-spacetime-coordinate-metric.pdf) | [0005-candidate-spacetime-coordinate-metric.tex](../docs/0005-candidate-spacetime-coordinate-metric.tex) | `CosmologicalModel/Curve.lean`, `CosmologicalModel/Length.lean`, `CosmologicalModel/SpatialVolume.lean`, `CosmologicalModel/Spacetime.lean` | PARTIAL |
| DOC-0006 | [0006-spherical-minkowski-hypersurface.pdf](../docs/0006-spherical-minkowski-hypersurface.pdf) | [0006-spherical-minkowski-hypersurface.tex](../docs/0006-spherical-minkowski-hypersurface.tex) | `CosmologicalModel/Curve.lean`, `CosmologicalModel/Length.lean`, `CosmologicalModel/SphericalEmbedding.lean` | PARTIAL |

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



## DOC-0004 claim inventory

DOC-0004 records a candidate spatial metric in a product coordinate chart and proves its determinant and finite-cutoff coordinate-volume behavior. It is marked PARTIAL because the Lean project does not yet construct the global torus quotient atlas or a global Riemannian volume measure. The constant 4 pi squared is defined as a positive coordinate-area factor; its identification with an iterated angular integral is stated as the usual coordinate calculation, not claimed as a Lean theorem.

| Claim ID | Claim | Lean declaration | Status |
|---|---|---|---|
| COORD-001 | The candidate spatial matrix is diagonal, with the squared proper-length density in the radial direction and equal transverse coefficients. | `spatialMetricDiagonal`, `spatialMetricMatrix` | FORMALIZED |
| COORD-002 | The coordinate determinant is the squared radial density times the square of the transverse coefficient. | `spatialMetricMatrix_det` | FORMALIZED |
| COORD-003 | The coordinate matrix is positive definite at positive time on the common branch, and positive semidefinite with zero determinant at the initial time. | `spatialMetricAtTime_posDef`, `spatialMetricMatrix_one_posSemidef`, `spatialMetricAtTime_zero_det_eq_zero` | FORMALIZED |
| COORD-004 | The square root of the determinant agrees with the candidate coordinate density when the parameter is at least one. | `spatialMetricVolumeDensity_eq_spatialVolumeDensity` | FORMALIZED |
| COORD-005 | The time-dependent finite-cutoff coordinate volume is defined using the fixed positive torus coordinate-area factor. | `parameterAtTime`, `torusCoordinateArea`, `torusCoordinateArea_pos`, `truncatedSpatialVolumeAtTime` | FORMALIZED |
| COORD-006 | Every finite-cutoff coordinate volume is zero at time zero. | `truncatedSpatialVolumeAtTime_zero` | FORMALIZED |
| COORD-007 | At every positive time, the truncated coordinate volumes tend to positive infinity as the radial cutoff tends to infinity. | `truncatedSpatialVolumeAtTime_tendsto_atTop` | FORMALIZED |
| COORD-008 | A global smooth torus quotient atlas and global Riemannian volume measure are constructed and identified with the coordinate calculation. | Pending | OPEN |



## DOC-0005 claim inventory

DOC-0005 formalizes a candidate four-dimensional diagonal coordinate matrix and its pointwise sign pattern. It is marked PARTIAL because no global Lorentzian manifold, tensor-field smoothness, connection, curvature, or Einstein-field-equation result is proved.

| Claim ID | Claim | Lean declaration | Status |
|---|---|---|---|
| SPACETIME-001 | The four diagonal coordinate coefficients define the candidate local spacetime matrix in time, radial, and two angular directions. | `spacetimeMetricDiagonal`, `spacetimeMetricMatrix` | FORMALIZED |
| SPACETIME-002 | The coordinate determinant is the negative of the squared radial density times the square of time. | `spacetimeMetricMatrix_det` | FORMALIZED |
| SPACETIME-003 | For positive time on the common branch, the diagonal has exactly one negative coefficient and three positive coefficients. | `spacetimeMetricMatrix_sign_pattern` | FORMALIZED |
| SPACETIME-004 | The candidate coordinate matrix is nondegenerate for positive time and degenerate at zero time. | `spacetimeMetricMatrix_det_ne_zero`, `spacetimeMetricMatrix_zero_det_eq_zero` | FORMALIZED |
| SPACETIME-005 | The candidate coordinate matrix is symmetric. | `spacetimeMetricMatrix_isSymm` | FORMALIZED |
| SPACETIME-006 | A globally defined Lorentzian manifold and smooth Lorentzian tensor field realizing these local coefficients are constructed. | Pending | OPEN |
| SPACETIME-007 | The Levi-Civita connection, curvature, and Einstein tensor are computed and formalized. | Pending | OPEN |
| SPACETIME-008 | A stress-energy source satisfying the Einstein equations, covariant conservation, and specified energy conditions is established. | Pending | OPEN |


## DOC-0006 claim inventory

DOC-0006 describes a spherical rotational hypersurface in flat Minkowski space. Its local radial identity is Lean-checked, but the primitive functions, global embedding and weighted volume classification remain analytic.

| Claim ID | Claim | Lean declaration | Status |
|---|---|---|---|
| SPHERE-001 | The prescribed radial and time-coordinate speeds induce exactly the original curve's squared proper-length density in the Minkowski radial directions. | `sphericalTimeSpeed`, `sphericalRadiusSpeed`, `inducedRadialCoefficient`, `sphericalEmbedding_inducedRadialMetric` | FORMALIZED |
| SPHERE-002 | The chosen time-coordinate speed and radial-coordinate speed are positive on the common branch for a at least one and x positive. | `sphericalTimeSpeed_pos`, `sphericalRadiusSpeed_pos` | FORMALIZED |
| SPHERE-003 | The global radial and time-coordinate primitives exist with the prescribed one-sided endpoint normalization and define a global rotational embedding. | Pending | OPEN |
| SPHERE-004 | At a equals one, the spherical radius is unbounded while the meridian proper length is finite, and the three-dimensional spherical volume is finite and strictly positive. | Pending | OPEN |
| SPHERE-005 | For every a greater than one, the spherical volume integral diverges. | Pending | OPEN |
| SPHERE-006 | The embedding can be translated by a finite constant so that its image lies strictly inside the future light cone. | Pending | OPEN |
| SPHERE-007 | The hypersurface family extends to a globally defined cosmological spacetime satisfying Einstein's equations with an admissible source. | Pending | OPEN |

## Cosmological construction

| Claim ID | Claim | Status |
|---|---|---|
| SPACE-001 | A three-dimensional spatial metric and its global proper-volume form on a defined manifold. | PARTIAL |
| SPACE-001a | In product coordinates, the diagonal metric matrix is formed from the curve's proper-length density and two equal transverse coefficients; its determinant is the radial coefficient times the square of the transverse coefficient. The matrix is positive definite at every positive time on the common branch and degenerate at the initial time. | `spatialMetricDiagonal`, `spatialMetricMatrix`, `spatialMetricMatrix_det`, `spatialMetricMatrix_posDef`, `spatialMetricMatrix_one_posSemidef`, `spatialMetricMatrix_one_det_eq_zero`, `spatialMetricVolumeDensity_eq_spatialVolumeDensity`, `spatialMetricAtTime_posDef`, `spatialMetricAtTime_zero_det_eq_zero` | FORMALIZED |
| SPACE-001b | A global smooth manifold atlas for the torus product and a globally defined Riemannian volume measure, rather than only the product-coordinate matrix and coordinate density. | Pending | OPEN |
| SPACE-002 | A global spatial-volume function defined as the Riemannian volume of each complete spatial slice. | PARTIAL |
| SPACE-002a | For the candidate coordinate model with parameter one plus time and the fixed torus coordinate-area factor, every finite-cutoff volume is zero at time zero and the truncated coordinate volumes tend to positive infinity as the radial cutoff tends to infinity at every positive time. | `parameterAtTime`, `torusCoordinateArea`, `truncatedSpatialVolumeAtTime`, `truncatedSpatialVolumeAtTime_zero`, `truncatedSpatialVolumeAtTime_tendsto_atTop` | FORMALIZED |
| SPACE-002b | Identification of the coordinate-cutoff limit with the global Riemannian volume measure on a rigorously defined complete spatial manifold. | Pending | OPEN |
| GR-001 | A four-dimensional Lorentzian metric extending the spatial slices as a global smooth tensor field, with a justified initial-boundary interpretation. | PARTIAL |
| GR-001a | The candidate diagonal coordinate matrix is symmetric, has one negative and three positive diagonal entries at every positive time on x > 1, and is nondegenerate there. Its determinant vanishes at zero time. | `spacetimeMetricMatrix`, `spacetimeMetricMatrix_sign_pattern`, `spacetimeMetricMatrix_det`, `spacetimeMetricMatrix_det_ne_zero`, `spacetimeMetricMatrix_zero_det_eq_zero`, `spacetimeMetricMatrix_isSymm` | FORMALIZED |
| GR-001b | A global Lorentzian manifold, smooth tensor-field construction, and admissible extension from the degenerate initial slice. | Pending | OPEN |
| GR-002 | Einstein tensor and the required stress-energy tensor for that spacetime metric. | OPEN |
| GR-003 | Stress-energy conservation, regularity, and the relevant energy conditions. | OPEN |
| INITIAL-001 | A defined degenerate zero-volume initial slice is formally represented by the candidate coordinate metric; its admissible extension as initial data for a spacetime solution remains open. | PARTIAL |
| INITIAL-001a | At zero time, the candidate spatial matrix is positive semidefinite with zero determinant, and every finite-cutoff coordinate volume is zero. | `spatialMetricMatrix_one_posSemidef`, `spatialMetricAtTime_zero_det_eq_zero`, `truncatedSpatialVolumeAtTime_zero` | FORMALIZED |
| INITIAL-001b | Existence of a mathematically admissible Lorentzian extension from the degenerate initial slice. | Pending | OPEN |

## Verification record

- Lean toolchain: `leanprover/lean4:v4.36.0`
- Mathlib revision: `v4.36.0`
- Verified source commit: `d64ecd37ffcaef7439bb08a494e0ec9a25f5da45`
- GitHub Actions run: [#48911120353 — successful full build](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/48911120353)
- The run passed the forbidden-placeholder scan and `lake build` for all 18,262 build jobs. In addition to the one-dimensional length classification, candidate torus-coordinate metric and candidate spacetime coordinate matrix, it verifies the spherical Minkowski branch's local radial induced-metric identity and positivity of its prescribed time/radius coordinate speeds. The global spherical primitives, future-light-cone placement, and weighted three-dimensional volume classification remain analytic rather than Lean-verified.

The verification record is tied to the exact source commit above. Subsequent metadata-only changes may produce a newer repository commit; the proof sources themselves must continue to pass the same pinned build and placeholder scan.

## Exact verification rule

A claim is called **Lean-verified** only when its exact theorem, hypotheses, and dependencies are included in the imported project, the forbidden-placeholder scan passes, and the full pinned project builds successfully. A failed or pending run never counts as verification.
