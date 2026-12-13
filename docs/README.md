# Research documents

The editable TeX sources and PDFs are kept together. The `Build mathematical notes` workflow runs the pinned Lean build and placeholder scan before compiling anything. It compiles a document only when its overall status in `../lean/FORMALIZATION_STATUS.md` is **FORMALIZED**. A successful LaTeX build never substitutes for mathematical verification.

Certified PDF editions require every mathematical result to have an exact Lean declaration and a passing complete pinned build. Explicitly labelled provisional research drafts may be published earlier, but must state that they are not Lean-verified.

## DOC-0001 — The Proposed Spacelike Curve

- PDF: [0001-proposed-spacelike-curve.pdf](0001-proposed-spacelike-curve.pdf)
- TeX source: [0001-proposed-spacelike-curve.tex](0001-proposed-spacelike-curve.tex)
- Lean module: [CosmologicalModel/Curve.lean](../lean/CosmologicalModel/Curve.lean)
- Scope: domain and radicand, differentiability, derivative formula, squared-slope identity, spacelike character.
- Status: **FORMALIZED**.
- Formal verification: the cleaned active project passed the full pinned Lean build and forbidden-placeholder scan in [guarded workflow run #48925469044](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/48925469044), on source commit `744a477fb2622b8fd84d4201c3e6b40aa8e9825b`.

## DOC-0002 — Divergence of the Proper-Length Tail

- PDF: [0002-divergence-of-proper-length-tail.pdf](0002-divergence-of-proper-length-tail.pdf)
- TeX source: [0002-divergence-of-proper-length-tail.tex](0002-divergence-of-proper-length-tail.tex)
- Lean module: [CosmologicalModel/Length.lean](../lean/CosmologicalModel/Length.lean)
- Scope: positive lower bound for the length density, continuity and integrability on compact interior intervals, finite-interval comparison, and divergence of every unbounded interior tail when a > 1.
- Status: **FORMALIZED**.
- Formal verification: included in the same full pinned Lean build linked under DOC-0001.

## DOC-0003 — Finite Proper Length at the Critical Parameter a = 1

- PDF: [0003-finite-proper-length-at-a-one.pdf](0003-finite-proper-length-at-a-one.pdf)
- TeX source: [0003-finite-proper-length-at-a-one.tex](0003-finite-proper-length-at-a-one.tex)
- Lean module: [CosmologicalModel/Length.lean](../lean/CosmologicalModel/Length.lean)
- Scope: exact density-square identity, endpoint and tail majorants, and integrability of the proper-length density over the full positive branch.
- Status: **FORMALIZED**.
- Formal verification: included in the full Lean build above.


## DOC-0007 — Curve-Generated Gaussian-Tapered Hyperbolic Spacelike Hypersurface

- PDF: [0007-curve-generated-hyperbolic-taper.pdf](0007-curve-generated-hyperbolic-taper.pdf)
- TeX source: [0007-curve-generated-hyperbolic-taper.tex](0007-curve-generated-hyperbolic-taper.tex)
- Lean module: [CosmologicalModel/CurveGeneratedHyperbolic.lean](../lean/CosmologicalModel/CurveGeneratedHyperbolic.lean)
- Scope: preserve the original curve as the exact central meridian; construct hyperbolic transverse sections in flat Minkowski spaces of dimension n+2; check induced spacelikeness and critical/supercritical induced volume.
- Main analytical candidate: `F_a(u,r) = sqrt(a) u - (sqrt(a) u - f_a(u)) exp(-(u r)^2)`.
- Analytical dimensional result in the provisional draft: finite positive critical induced measure for every finite integer n ≥ 1; infinite supercritical induced measure for every n ≥ 1.
- Accepted Lean helper baseline: TAPER-001–004 and TAPER-009–010 are verified in successful full pinned builds #111 and #112 on source commit `00ddcccfa65185e92b06155289f9711ab5d582ee`.
- Current proof frontier: TAPER-011–013 establish majorant and transformed-density integrability (full pinned workflows #165 and #171). TAPER-014–015 establish the pointwise density/Jacobian identity and radial-slice substitution (workflows #183 and #191). TAPER-016–017 establish the original-coordinate critical finite-positive result and the supercritical determinant lower bound (workflow #198). TAPER-018, `supercriticalTotalVolumeENN_eq_top`, establishes infinite supercritical radial volume on the positive branch; full pinned workflow [#66](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49129953698) checked out source commit `81a54dd7fa76a2836b389eb80fe2ad7d41e18f83`, passed the placeholder scan, and built the complete Lean project (18,258 jobs).
- Cleaned aggregate verification: full pinned workflow [#178](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49118644044) passed the placeholder scan and complete `lake build` on source commit `65493f2945cf902d4a88292474b78bcd8279fc0c`, after the obsolete spherical module and import were removed.
- Status: **PARTIAL**. The finite-positive critical result and infinite supercritical result are Lean-verified for the currently formalized positive meridian/transverse quadrant (up to the finite positive angular unit-sphere area factor). The negative meridian branch, smooth centre extension, global injectivity/regularity, curvature, and global foliation remain open or partial.
- PDF status: **PROVISIONAL ANALYTIC DRAFT — NOT LEAN-VERIFIED**. This working paper is not a certified mathematical result.
- Verification history: [editable DOC-0007 verification log](0007-verification-log.md).
