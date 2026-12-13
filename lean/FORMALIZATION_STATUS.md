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
- **WORKING / UNVERIFIED** — a proof declaration is present on a development branch, but no successful complete pinned Lean build has verified that source commit.

## Document inventory

| Document ID | Source PDF | TeX/source | Lean modules | Overall status |
|---|---|---|---|---|
| DOC-0001 | [0001-proposed-spacelike-curve.pdf](../docs/0001-proposed-spacelike-curve.pdf) | [0001-proposed-spacelike-curve.tex](../docs/0001-proposed-spacelike-curve.tex) | `CosmologicalModel/Curve.lean` | FORMALIZED |
| DOC-0002 | [0002-divergence-of-proper-length-tail.pdf](../docs/0002-divergence-of-proper-length-tail.pdf) | [0002-divergence-of-proper-length-tail.tex](../docs/0002-divergence-of-proper-length-tail.tex) | `CosmologicalModel/Curve.lean`, `CosmologicalModel/Length.lean` | FORMALIZED |
| DOC-0003 | [0003-finite-proper-length-at-a-one.pdf](../docs/0003-finite-proper-length-at-a-one.pdf) | [0003-finite-proper-length-at-a-one.tex](../docs/0003-finite-proper-length-at-a-one.tex) | `CosmologicalModel/Curve.lean`, `CosmologicalModel/Length.lean` | FORMALIZED |
| DOC-0006 | [0006-spherical-minkowski-hypersurface.pdf](../docs/0006-spherical-minkowski-hypersurface.pdf) | [0006-spherical-minkowski-hypersurface.tex](../docs/0006-spherical-minkowski-hypersurface.tex) | `CosmologicalModel/SphericalEmbedding.lean` | PARTIAL |
| DOC-0007 | [0007-curve-generated-hyperbolic-taper.pdf](../docs/0007-curve-generated-hyperbolic-taper.pdf) | [0007-curve-generated-hyperbolic-taper.tex](../docs/0007-curve-generated-hyperbolic-taper.tex) | `CosmologicalModel/CurveGeneratedHyperbolic.lean` | PARTIAL |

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



## DOC-0006 active claim inventory — spherical Minkowski construction

DOC-0006 is the active geometric construction again. It defines a rotational spacelike hypersurface in flat 3+1-dimensional Minkowski space. Its prescribed time and radius speeds satisfy the local identity that preserves the original curve's meridian proper-length density. The analytic paper also argues for unbounded ambient radius, finite positive critical three-volume, and infinite supercritical three-volume. Those global integral claims have not yet been transcribed completely into Lean, so the document remains PARTIAL and its current PDF is a pre-formalization release.

| Claim ID | Claim | Lean declaration | Status |
|---|---|---|---|
| SPHERE-001 | The prescribed radial and time-coordinate speeds induce exactly the original curve's squared proper-length density in the Minkowski radial directions. | `sphericalEmbedding_inducedRadialMetric` | FORMALIZED |
| SPHERE-002 | The chosen time-coordinate speed and radial-coordinate speed are positive on the common branch. | `sphericalTimeSpeed_pos`, `sphericalRadiusSpeed_pos` | FORMALIZED |
| SPHERE-003 | The global radial and time-coordinate primitives define the full rotational slice with the stated endpoint normalization. | Pending | OPEN |
| SPHERE-004 | Every slice has unbounded ambient radius; at a = 1 the radius grows at least logarithmically, and for a > 1 it grows without bound. | Analytic estimates in DOC-0006; Lean radius-primitive proof pending | PARTIAL |
| SPHERE-005 | The critical slice has finite, strictly positive three-dimensional volume. | Analytic argument in DOC-0006; weighted improper-integral proof pending | PARTIAL |
| SPHERE-006 | Every supercritical slice has infinite three-dimensional volume. | Analytic argument in DOC-0006; weighted improper-integral proof pending | PARTIAL |
| SPHERE-007 | The parameterized family is globally non-intersecting and foliates a specified Minkowski region. | Pending | OPEN |
| SPHERE-008 | The translated hypersurfaces lie strictly inside the future light cone under the stated asymptotic normalization. | Analytic argument in DOC-0006; Lean proof pending | PARTIAL |


## DOC-0007 provisional claim inventory — curve-generated Gaussian hyperbolic taper

DOC-0007 is a new candidate and does not replace the DOC-0006 spherical baseline. It embeds the original curve as the central meridian of a hypersurface in flat Minkowski space of dimension n+2. The transverse Milne-hyperbolic directions are contracted by a Gaussian taper:

```math
F_a(u,r)=\sqrt a\,u-\left(\sqrt a\,u-f_a(u)\right)e^{-(ur)^2}.
```

The current TeX/PDF remains a provisional analytic draft. Lean now checks the central-section identity; the exact radial Gram determinant factorization; profile-gap and slope-excess positivity/bounds; derivative identities for the original profile, profile gap, Gaussian taper, and both partial derivatives of the immersion height; strict positivity of the radial Gram determinant; positive definiteness of the two-coordinate radial metric block; and integrability of the critical slope excess and its square root. The higher-dimensional critical and supercritical volume integrals, angular-centre regularity, global embedding/foliation, and curvature are not yet fully formalized. DOC-0007 therefore remains PARTIAL.

| Claim ID | Claim | Lean declaration / evidence | Status |
|---|---|---|---|
| TAPER-001 | The embedded height recovers the original profile at hyperbolic radius zero. | `surfaceHeight_center` | FORMALIZED |
| TAPER-002 | The radial Gram determinant has the exact Gaussian-taper factorization. | `radialGramDeterminant_factorization` | FORMALIZED |
| TAPER-003 | The displayed formulas for the profile, profile gap, Gaussian taper, and both partial derivatives of the immersion height are the actual derivatives. | `curveProfile_hasDerivAt`, `profileGap_hasDerivAt`, `taperWeight_hasDerivAt_u`, `taperWeight_hasDerivAt_r`, `surfaceHeight_hasDerivAt_u`, `surfaceHeight_hasDerivAt_r` | FORMALIZED |
| TAPER-004 | The induced two-coordinate radial metric block is positive definite for every a ≥ 1 and every interior point. | `radialGramDeterminantFactored_pos`, `radialGramDeterminant_pos`, `radialBlockQuadraticForm_pos` | FORMALIZED |
| TAPER-005 | At a = 1, total induced volume is finite and strictly positive for every finite integer section dimension n ≥ 1. | Gaussian domination argument in DOC-0007; Lean improper-integral proofs pending | PARTIAL |
| TAPER-006 | For every a > 1, total induced volume is infinite for every finite integer section dimension n ≥ 1. | Positive transverse-tail limit in DOC-0007; Lean proof pending | PARTIAL |
| TAPER-007 | The immersion is globally injective and regular, and the induced metric extends smoothly across the hyperbolic centre. | Coordinate reconstruction and smooth-centre argument; Lean proof pending | PARTIAL |
| TAPER-008 | Curvature invariants, geodesic completeness, and any global spacetime foliation have been fully classified. | Not yet developed | OPEN |
| TAPER-009 | The profile gap is positive, has an exact rationalized expression and inverse-cubic bound, and the profile slope excess is positive; the profile derivative agrees with the original curve derivative. | `profileGap_pos`, `profileGap_rationalized`, `profileGap_le_inverse_asymptoticProduct`, `slopeExcess_pos`, `profileDerivative_eq_curveDerivative` | FORMALIZED |
| TAPER-010 | At the critical parameter, the profile slope excess and its square root are integrable over the full open branch, each dominated by the original proper-length density. | `slopeExcess_one_le_properLengthDensity`, `sqrt_slopeExcess_one_le_properLengthDensity`, `slopeExcess_one_integrableOn`, `sqrt_slopeExcess_one_integrableOn` | FORMALIZED |
| TAPER-011 | The separated four-term Gaussian majorant is integrable on the meridian/transverse parameter quadrant for every real n ≥ 1. | `criticalVolumeMajorant_integrableOn`; full pinned PR workflow #165 on source commit `62ebdd8323d52d23beedc62883dfc5ff063c629f` | FORMALIZED on PR #25 |
| TAPER-012 | The exact transformed critical induced-volume density is pointwise bounded by that majorant for u > 1, w ≥ 0, and n ≥ 1. | `criticalTransformedVolumeDensity_le_majorant`; full pinned PR workflow #165 on source commit `62ebdd8323d52d23beedc62883dfc5ff063c629f` | FORMALIZED on PR #25 |
| TAPER-013 | The exact transformed critical induced-volume density is integrable over the full parameter quadrant for every n ≥ 1. | `criticalTransformedVolumeDensity_integrableOn`; full pinned PR workflow #171 on source commit `568a6a9140c10c7466b4b525a88b7b42ea6c68ab` | FORMALIZED on PR #25 |

The Gaussian tail decays faster than the exponential growth of every fixed finite-dimensional hyperbolic section. This removes the dimension cutoff present in the earlier squared-sech taper experiment. In addition to the earlier derivative, radial positive-definiteness, profile-bound, and slope-integrability foundations, PR #25 now Lean-verifies integrability of the four-term Gaussian majorant (TAPER-011), pointwise domination of the exact critical density by that majorant (TAPER-012), and integrability of the exact transformed critical density on the full parameter quadrant (TAPER-013). These are intermediate coordinate-density results; they do not yet establish the exact global hypersurface-volume theorem, strict positivity of the critical volume, or the supercritical infinite-volume theorem. The critical meridian still has finite intrinsic length and escapes to ambient infinity, so the induced metric has a finite-distance asymptotic end; this is not an artificial transverse truncation. No curvature singularity or global spacetime foliation is asserted.

## DOC-0007 verified proof frontier

- Verified source on `main`: `00ddcccfa65185e92b06155289f9711ab5d582ee`.
- Pull-request Lean run: [#111 — successful full pinned Lean build](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49042952031).
- The run passed the forbidden-placeholder/user-axiom scan and `lake build` from `./lean/` (18,260 build jobs). It includes the DOC-0007 derivative, radial determinant, radial-block positive-definiteness, profile-bound, and critical slope-integrability declarations listed above.
- Main-branch verification: [#112 — successful full pinned Lean build](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49043152825) on `00ddcccfa65185e92b06155289f9711ab5d582ee`.
- Run #112 passed the forbidden-placeholder/user-axiom scan and `lake build` from `./lean/` (18,260 build jobs), verifying the listed DOC-0007 helper results on the merged main branch.

The overall DOC-0007 status remains **PARTIAL**. TAPER-011 through TAPER-013 are Lean-verified on PR #25, but the exact finite-positive critical total-volume theorem and the infinite supercritical total-volume theorem are not yet Lean-verified.

### PR #25 verified frontier

Full pinned Lean [workflow #165](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49114273828) succeeded on source commit `62ebdd8323d52d23beedc62883dfc5ff063c629f`, passing the forbidden-placeholder/user-axiom scan and the complete `lake build`. It verifies TAPER-011 and TAPER-012.

Full pinned Lean [workflow #171](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49115810628) succeeded on source commit `568a6a9140c10c7466b4b525a88b7b42ea6c68ab`, again passing the placeholder scan and the complete `lake build`. It verifies TAPER-013, the integrability of the exact transformed critical density over the full parameter quadrant.

These three additional results are Lean-verified on PR #25, but have not yet been merged into `main`. They establish critical-density integrability in the chosen coordinates; the exact global hypersurface-volume theorem, strict positivity, and the supercritical infinite-volume theorem remain separate proof obligations.

## DOC-0007 critical-volume proof attempt — 13 December 2026

This section tracks intermediate declarations on [PR #25](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/pull/25), branch `doc-0007/critical-density-majorant-bound`. They are deliberately separated from the accepted Lean baseline above.

| Claim ID | Intermediate claim | Lean declaration | Status |
|---|---|---|---|
| TAPER-011 | The separated four-term Gaussian majorant is integrable on the meridian/transverse parameter quadrant for every real n ≥ 1. | `criticalVolumeMajorant_integrableOn` | FORMALIZED on PR #25 (#165) |
| TAPER-012 | The exact transformed critical induced-volume density is pointwise bounded by that majorant for u > 1, w ≥ 0, and n ≥ 1. | `criticalTransformedVolumeDensity_le_majorant` | FORMALIZED on PR #25 (#165) |
| TAPER-013 | The exact transformed critical induced-volume density is integrable over the full parameter quadrant for every n ≥ 1. | `criticalTransformedVolumeDensity_integrableOn` | FORMALIZED on PR #25 (#171) |

The intended implication is that the pointwise density bound combined with majorant integrability proves finiteness of the critical total volume. A separate positive lower bound on a nonempty open parameter region is still required to prove strict positivity. The supercritical theorem is a separate argument: on a compact meridian interval, the radial determinant tends to a strictly positive limit as the transverse coordinate tends to infinity, giving an infinite transverse tail in every finite section dimension.

### Build history for PR #25

- Earlier accepted helper baseline: main source commit `00ddcccfa65185e92b06155289f9711ab5d582ee`, with successful full pinned Lean builds in [PR workflow #111](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49042952031) and [main workflow #112](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49043152825). These runs verify TAPER-001–004 and TAPER-009–010 only.
- PR #25 source commit `8181032f1a5beaef640e31cea8fed2f3d0bdb766`: [workflow #158](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49109864293) failed during `lake build`. The forbidden-placeholder/user-axiom scan passed. The compiler reported a non-definitional function equality, a duplicated exponential rewrite, and a heartbeat timeout in the last density comparison.
- Follow-up source commit `5291dc5d17efbc602d4fdf61d9fe2dd8e8581a9e` repaired the non-definitional function equality and duplicate exponential rewrite. Full pinned workflow [#160](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49112932750), on documentation/source commit `9f1fc97039b892a3b56138fa0b0efe43c4e23384`, passed the placeholder scan but failed at the final density-to-majorant equality.
- Source commit `62ebdd8323d52d23beedc62883dfc5ff063c629f`: full pinned [workflow #165](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49114273828) succeeded and verified TAPER-011 and TAPER-012.
- TAPER-013 measurability proof attempts #167 and #169 failed after the placeholder scan; #168 was cancelled. Workflow #170 passed the placeholder scan but hit deterministic heartbeat timeouts during measurability elaboration.
- Source commit `568a6a9140c10c7466b4b525a88b7b42ea6c68ab` split the measurability proof into smaller helper facts. Full pinned [workflow #171](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49115810628) succeeded, verifying TAPER-013.

The complete current ledger remains **DOC-0007: PARTIAL**. Neither higher-dimensional improper-volume theorem is certified. See [the dated verification log](../docs/0007-verification-log.pdf) and its [editable source](../docs/0007-verification-log.md).

## PDF acceptance gate

The mathematical-notes workflow first runs the pinned Lean toolchain, the forbidden-placeholder scan, and the complete `lake build`. It then builds only documents whose overall ledger status is **FORMALIZED**. A PDF build succeeding is not itself a proof. DOC-0006 will receive a new PDF revision only after all mathematical claims in that revision have corresponding Lean declarations and the full build passes.

## Verification record

- Lean toolchain: `leanprover/lean4:v4.36.0`
- Mathlib revision: `v4.36.0`
- Verified source commit: `744a477fb2622b8fd84d4201c3e6b40aa8e9825b`
- GitHub Actions run: [#48925469044 — successful guarded Lean build and PDF workflow](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/48925469044)
- This run passed the forbidden-placeholder scan and the complete pinned `lake build` (18,258 build jobs) before PDF compilation. It verifies the active aggregate: the curve and one-dimensional length results, plus the DOC-0006 local radial identity and coordinate-speed positivity. It does not prove the global radius primitive, the spherical volume integrals, future-cone placement, or a global non-intersecting foliation. The same workflow compiled the FORMALIZED papers DOC-0001 through DOC-0003 and explicitly withheld DOC-0006 because its ledger status is PARTIAL.

The verification record is tied to the exact source commit above. Subsequent metadata-only changes may produce a newer repository commit; the proof sources themselves must continue to pass the same pinned build and placeholder scan.

## Exact verification rule

A claim is called **Lean-verified** only when its exact theorem, hypotheses, and dependencies are included in the imported project, the forbidden-placeholder scan passes, and the full pinned project builds successfully. A failed or pending run never counts as verification.
