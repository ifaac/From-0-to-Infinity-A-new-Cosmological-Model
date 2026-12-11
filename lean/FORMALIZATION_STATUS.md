# Lean formalization status

## Acceptance standard

A PDF result is marked **FORMALIZED** only when:

1. Its exact statements, definitions, and hypotheses are represented in Lean.
2. The complete proof is checked, including differentiability, domain restrictions, endpoint behavior, and every limit argument used by the document.
3. Any physical interpretation is kept separate from the mathematical theorem. For a claimed spacetime solution, the metric, curvature, Einstein tensor, stress-energy tensor, conservation laws, and relevant energy conditions are checked.
4. The module has no `sorry`, `admit`, or user-defined axioms.
5. The full pinned project passes `lake build` from this directory and the CI placeholder scan.

A successful build proves only the declarations imported by the project. It does not certify a PDF merely because some related lemmas compile.

## Status vocabulary

- **NOT FORMALIZED** — no complete Lean derivation.
- **PARTIAL** — some relevant statements are formalized, but at least one established claim remains outside Lean.
- **CONDITIONAL** — the complete implication is proved under explicit theorem hypotheses; this does not prove those hypotheses.
- **NUMERICAL** — supported by a reproducible computation, not a general proof.
- **OPEN** — an unresolved target, conjecture, or physical interpretation.
- **FORMALIZED** — every established mathematical claim in the document meets the acceptance standard.

## Document inventory

| Document ID | Source PDF | TeX/source | Lean modules | Overall status |
|---|---|---|---|---|
| DOC-0001 | [0001-proposed-spacelike-curve.pdf](../docs/0001-proposed-spacelike-curve.pdf) | [0001-proposed-spacelike-curve.tex](../docs/0001-proposed-spacelike-curve.tex) | `CosmologicalModel/Curve.lean` | PARTIAL pending successful full CI |

## DOC-0001 claim inventory

The paper formalizes the curve's local differential geometry. Its stated scope deliberately excludes improper-integral classification and cosmological spacetime construction.

| Claim ID | Claim | Lean declaration | Status |
|---|---|---|---|
| CURVE-001 | The radicand is positive for $`u>1`$. | `radicand_pos` | FORMALIZED candidate; full CI pending |
| CURVE-002 | The radicand vanishes at $`u=1`$. | `radicand_at_boundary` | FORMALIZED candidate; full CI pending |
| CURVE-003 | The radicand derivative is $`1+u^{-2}`$ away from zero. | `radicand_hasDerivAt` | FORMALIZED candidate; full CI pending |
| CURVE-004 | The curve has the stated derivative on $`u=ax^2>1`$. | `curve_hasDerivAt` | FORMALIZED candidate; full CI pending |
| CURVE-005 | The squared derivative equals $`a(u^2+1)^2/[u^2(u^2-1)]`$. | `curveDerivative_sq` | FORMALIZED candidate; full CI pending |
| CURVE-006 | The exact identity for slope squared minus one holds. | `slopeSq_sub_one` | FORMALIZED candidate; full CI pending |
| CURVE-007 | The curve is spacelike for $`a\geq1`$ and $`u>1`$. | `slopeSq_gt_one`, `curve_spacelike` | FORMALIZED candidate; full CI pending |
| CURVE-008 | Finite improper length at (a=1). | Pending | OPEN |
| CURVE-009 | Infinite improper length at (a>1). | Pending | OPEN |
| CURVE-010 | Endpoint asymptotics and regularity. | Pending | OPEN |
| CURVE-011 | Three-dimensional spatial volume. | Pending | OPEN |
| CURVE-012 | Einstein equations and stress-energy consistency. | Pending | OPEN |
| CURVE-013 | Degenerate zero-volume initial slice and admissible extension. | Pending | OPEN |

The word “candidate” means the theorem has been written in Lean but must not be treated as accepted verification until the full CI run for its exact commit passes. A derivative theorem about the curve is distinct from an algebraic identity about a proposed slope expression.

## Exact verification rule

A claim is marked **Lean-verified** only after the current `main` commit passes the pinned project build and forbidden-placeholder scan. The successful run and verified commit must be recorded here. A failed or pending run never counts as verification.
