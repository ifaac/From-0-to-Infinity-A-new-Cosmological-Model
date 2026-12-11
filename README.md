# From Zero to Infinity: A New Cosmological Model

This repository develops and tests a geometric/cosmological proposal based on the spacelike curve

`y(x)=\sqrt{a x^2-1/(a x^2)}`.

The central question is whether a family of spacelike hypersurfaces can have finite (ideally degenerate-zero) initial spatial volume while every later slice has infinite proper volume, and whether such a construction can be embedded in a spacetime satisfying Einstein's field equations with physically acceptable matter.

## Research discipline

- The original derivation and every published PDF are preserved as source material.
- Each mathematical claim in a PDF is assigned a stable claim ID and matched to a Lean theorem (or explicitly classified as not yet formalized, conditional, numerical, or open).
- A PDF is **not** Lean-verified merely because a related Lean file compiles. The statement and its complete derivation must be formalized.
- No `sorry`, `admit`, or user-defined axioms are permitted in accepted proofs.
- All Lean commands are run from `./lean/`, and CI builds the complete Lean project.
- Numerical and symbolic-computation checks are supporting evidence, not substitutes for proof.

## First geometric target

For

`u = a x^2 > 1`,

`y^2=u-u^{-1}`.

Differentiation gives

`(dy/dx)^2 = a (u^2+1)^2/[u^2(u^2-1)]`.

Hence

`(dy/dx)^2-1 = [(a-1)u^4+(2a+1)u^2+a]/[u^2(u^2-1)]`.

The induced spacelike length element in the 1+1-dimensional Minkowski metric `ds^2=dx^2-dy^2` is

`dℓ = sqrt((dy/dx)^2-1) dx`.

The first formalization target is to verify the exact algebra, domain, spacelikeness, and finite/infinite improper-length claims with all endpoint and asymptotic arguments explicit.

## Repository layout

- `docs/`: original PDFs and their editable TeX/source files.
- `lean/`: definitions, theorem statements, proofs, and the formalization ledger.
- `.github/workflows/lean-ci.yml`: pinned Lean/Mathlib build and forbidden-placeholder scan.

## Important distinction

A finite-to-infinite change in the total volume of noncompact slices can arise from a non-uniform global limit. That alone does not establish a change of spatial topology, a physical creation of points, or a solution with realistic matter. The project will keep these claims separate and prove only what the formalized hypotheses justify.
