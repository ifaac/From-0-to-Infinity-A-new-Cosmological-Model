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
- **SUPERSEDED** — retained as a historical record, but no longer part of the active model.

## Document inventory

| Document ID | Source PDF | TeX/source | Lean modules | Overall status |
|---|---|---|---|---|
| DOC-0001 | [0001-proposed-spacelike-curve.pdf](../docs/0001-proposed-spacelike-curve.pdf) | [0001-proposed-spacelike-curve.tex](../docs/0001-proposed-spacelike-curve.tex) | `CosmologicalModel/Curve.lean` | FORMALIZED |
| DOC-0002 | [0002-divergence-of-proper-length-tail.pdf](../docs/0002-divergence-of-proper-length-tail.pdf) | [0002-divergence-of-proper-length-tail.tex](../docs/0002-divergence-of-proper-length-tail.tex) | `CosmologicalModel/Curve.lean`, `CosmologicalModel/Length.lean` | FORMALIZED |
| DOC-0003 | [0003-finite-proper-length-at-a-one.pdf](../docs/0003-finite-proper-length-at-a-one.pdf) | [0003-finite-proper-length-at-a-one.tex](../docs/0003-finite-proper-length-at-a-one.tex) | `CosmologicalModel/Curve.lean`, `CosmologicalModel/Length.lean` | FORMALIZED |
| DOC-0004 | [0004-candidate-spatial-coordinate-volume.pdf](../docs/0004-candidate-spatial-coordinate-volume.pdf) | [0004-candidate-spatial-coordinate-volume.tex](../docs/0004-candidate-spatial-coordinate-volume.tex) | Legacy torus module | SUPERSEDED |
| DOC-0006 | [0006-spherical-minkowski-hypersurface.pdf](../docs/0006-spherical-minkowski-hypersurface.pdf) | [0006-spherical-minkowski-hypersurface.tex](../docs/0006-spherical-minkowski-hypersurface.tex) | `CosmologicalModel/SphericalEmbedding.lean` | SUPERSEDED (single-slice precursor) |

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



## DOC-0004 historical claim inventory (superseded torus alternative)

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



## DOC-0005 historical claim inventory (superseded torus alternative)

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


## DOC-0006 historical claim inventory (superseded single-slice precursor)

DOC-0006 records a useful spherical slice construction whose meridian preserves the original curve's proper-length density. It obtains finite positive spherical volume at the critical parameter and infinite volume for every parameter above one. It does not construct a time-dependent four-dimensional foliation. The paper and its sources are retained for historical comparison and as analytic input; DOC-0006 is no longer the active spacetime model.

| Claim ID | Claim | Lean declaration | Status |
|---|---|---|---|
| SPHERE-001 | The prescribed radial and time-coordinate speeds induce exactly the original curve's squared proper-length density in the Minkowski radial directions. | `sphericalEmbedding_inducedRadialMetric` | FORMALIZED |
| SPHERE-002 | The chosen time-coordinate speed and radial-coordinate speed are positive on the common branch. | `sphericalTimeSpeed_pos`, `sphericalRadiusSpeed_pos` | FORMALIZED |
| SPHERE-003 | The global radial and time-coordinate primitives define the full rotational slice. | Not formalized | OPEN |
| SPHERE-004 | The critical spherical slice has finite positive volume. | Analytic argument in DOC-0006 | PARTIAL |
| SPHERE-005 | Every supercritical spherical slice has infinite volume. | Analytic argument in DOC-0006 | PARTIAL |
| SPHERE-006 | The full family forms a non-intersecting spacetime foliation. | Not established by DOC-0006 | OPEN |

## Active programme: flat spherical foliation

The active target is a one-parameter family of spherical spacelike hypersurfaces embedded as a foliation of a region of flat three-plus-one-dimensional Minkowski spacetime. The curve parameter is shifted according to the time parameter by adding one. The required spatial-volume classification is

```math
0\lt V(0)\lt\infty,\qquad V(t)=\infty\quad(t>0).
```

Zero initial volume is **not** the target.

For a radial coordinate map from time and radius parameters to Minkowski time and radius, let its Jacobian be

```math
J=T_tR_x-T_xR_t.
```

The exact time-radial block of the pulled-back Minkowski metric has determinant

```math
\det(g_{AB})=-J^2.
```

This is a local algebraic identity; the particular family must still be shown to have a nonzero Jacobian everywhere and to be globally injective.

| Claim ID | Claim | Lean declaration | Status |
|---|---|---|---|
| FLAT-001 | The time-radial pullback metric block has determinant equal to minus the square of the radial Jacobian. | `radialSpacetimeMetricMatrix_det` | FORMALIZED |
| FLAT-002 | Nondegeneracy of the time-radial block is equivalent to a nonzero radial Jacobian. | `radialSpacetimeMetricMatrix_det_ne_zero_iff` | FORMALIZED |
| FLAT-003 | A nonzero radial Jacobian makes the radial block have negative determinant and Lorentzian sign split. | `radialSpacetimeMetricMatrix_det_neg` | FORMALIZED |
| FLAT-004 | The spatial radial coefficient of the selected spherical slices is exactly the original curve's squared proper-length density. | `chosen_slice_radial_coefficient` | FORMALIZED |
| FLAT-005 | The proposed time/radius primitives are globally defined and sufficiently regular on a common radial domain. | Pending | OPEN |
| FLAT-006 | The family-specific Jacobian has one strict sign throughout the spacetime domain. | Pending | OPEN |
| FLAT-007 | The slice family is globally injective, non-intersecting, and foliates a well-defined Minkowski region. | Pending | OPEN |
| FLAT-008 | The initial slice has finite positive volume and every positive-time slice has infinite volume, with the volume integral fully formalized in Lean. | Analytic slice estimates in DOC-0006; Lean integral proof pending | PARTIAL |
| FLAT-009 | The resulting four-dimensional metric is globally the pullback of Minkowski space and its Riemann tensor vanishes. | Conditional on FLAT-005–007; tensor proof pending | OPEN |
| FLAT-010 | The metric and its vacuum source satisfy the Einstein equations on the foliated region. | Follows geometrically if the flat pullback is established; not yet formalized | OPEN |

The DOC-0006 slice estimates are a starting point for FLAT-008, not a substitute for proving the volume theorem in Lean. The generic determinant identity does not prove FLAT-006 or FLAT-007.

## Verification record

- Lean toolchain: `leanprover/lean4:v4.36.0`
- Mathlib revision: `v4.36.0`
- Verified source commit: `ccd7b4aa5beab3262ff2a078f4617e6bd0bc3569`
- GitHub Actions run: [#48920611922 — successful full build](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/48920611922)
- The run passed the forbidden-placeholder scan and the complete pinned `lake build`. It verifies the one-dimensional curve-length results, the earlier spherical slice's local radial identity, and the new generic time-radial determinant/Jacobian identities. It does not prove that the proposed family-specific Jacobian is nonzero, that the slices form a global foliation, or that the spherical volume integrals are Lean-verified.

The verification record is tied to the exact source commit above. Subsequent metadata-only changes may produce a newer repository commit; the proof sources themselves must continue to pass the same pinned build and placeholder scan.

## Exact verification rule

A claim is called **Lean-verified** only when its exact theorem, hypotheses, and dependencies are included in the imported project, the forbidden-placeholder scan passes, and the full pinned project builds successfully. A failed or pending run never counts as verification.
