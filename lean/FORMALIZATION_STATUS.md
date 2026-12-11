# Lean formalization status

## Acceptance standard

A PDF result is marked **FORMALIZED** only when:

1. Its exact statement, definitions, and hypotheses are represented in Lean.
2. The complete proof is checked, including differentiability, domain restrictions, improper-integral convergence or divergence, asymptotic estimates, and all limit exchanges used.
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

No research PDFs have yet been added to this repository.

| Document ID | Source PDF | TeX/source | Lean modules | Overall status |
|---|---|---|---|---|
| DOC-0001 | Pending | Pending | `CosmologicalModel/Curve.lean` (supporting algebra only) | OPEN |

## Initial curve claim inventory

| Claim ID | Claim | Lean declaration | Status |
|---|---|---|---|
| CURVE-001 | The radicand is positive for u > 1. | `radicand_pos` | PARTIAL foundation |
| CURVE-002 | The radicand vanishes at u = 1. | `radicand_at_boundary` | FORMALIZED identity |
| CURVE-003 | Exact expression for (dy/dx)^2 - 1. | `slopeSq_sub_one` | FORMALIZED algebra, conditional on the derivative formula |
| CURVE-004 | Spacelikeness for a >= 1 and u > 1. | `slopeSq_gt_one` | PARTIAL until the derivative is formally verified |
| CURVE-005 | Finite improper length at a = 1. | Pending | OPEN |
| CURVE-006 | Infinite improper length for a > 1. | Pending | OPEN |
| CURVE-007 | Endpoint behavior and regularity at u = 1. | Pending | OPEN |
| CURVE-008 | A 3+1-dimensional spacetime embedding. | Pending | OPEN |
| CURVE-009 | Einstein equations and stress-energy consistency. | Pending | OPEN |
| CURVE-010 | Degenerate zero-volume initial slice and admissible extension. | Pending | OPEN |

The labels above are deliberately conservative. In particular, `slopeSq_gt_one` proves a conditional algebraic fact about the proposed squared-slope expression; it does not yet prove that expression is the derivative of the curve in Lean.
