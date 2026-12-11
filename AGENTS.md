# Instructions for research and formalization

## Core rule

Every mathematical result claimed in a PDF must be tracked individually and connected to its complete Lean formalization. Lean must verify the mathematical statement and the derivation, not merely a nearby identity.

## Workflow for each paper

1. Preserve the original PDF unchanged in `docs/`.
2. Preserve the editable TeX source, if available, beside it.
3. Record a stable document ID, filename, version/date, and source provenance in `lean/FORMALIZATION_STATUS.md`.
4. Extract every definition, hypothesis, lemma, theorem, inequality, asymptotic statement, and limiting claim into a claim inventory.
5. Formalize definitions and hypotheses explicitly in Lean. Do not silently strengthen hypotheses or weaken conclusions.
6. Prove each claim in Lean, including domain restrictions, differentiability, endpoint behavior, improper-integral convergence/divergence, and limit exchanges.
7. Make the Lean project root import every accepted module.
8. Run `lake build` from `./lean/` and the forbidden-placeholder scan.
9. Mark a result verified only when the exact source revision and successful CI run are recorded.

## Forbidden shortcuts

- No `sorry`, `admit`, `implemented_by` escape hatches, or user-defined axioms.
- No theorem may be marked verified solely because a PDF compiles, a CAS simplifies an expression, or a numerical integral looks convergent.
- No use of an unproved asymptotic equivalence to infer convergence of an improper integral.
- No exchange of limits and improper integrals without a proved theorem and explicit hypotheses.
- No claim that a foliation effect is physical expansion without distinguishing intrinsic slice geometry, extrinsic curvature, spacetime curvature, topology, and Einstein constraints.
- No claim of an Einstein-equation solution until the metric, Einstein tensor, stress-energy tensor, conservation equations, and stated energy conditions have been checked.

## Lean commands

Run all Lake commands from `./lean/`:

```sh
lake update
lake exe cache get
lake build
```

The CI workflow must use the same pinned toolchain and build the complete project.
