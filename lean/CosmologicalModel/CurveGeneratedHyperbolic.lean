import CosmologicalModel.Length

/-!
# DOC-0007: curve-generated hyperbolic-tapered spacelike hypersurfaces

This module starts the formalization of a new candidate embedded in flat
higher-dimensional Minkowski space. The centre meridian is the original
curve y_a, and the transverse Milne-hyperbolic directions are tapered by
sech^2 (sqrt 5 * u * r).

Only definitions, the centre-section identity, and an algebraic determinant
factorization are formalized here. Global positivity and all improper-volume
classifications remain analytic research targets and are not claimed
Lean-verified.
-/

namespace CosmologicalModel.CurveGeneratedHyperbolic

/-- The original curve profile, written with radial variable u. -/
noncomputable def curveProfile (a u : ℝ) : ℝ :=
  Real.sqrt (a * u ^ 2 - 1 / (a * u ^ 2))

/-- The asymptotic profile approached as the hyperbolic radius tends to infinity. -/
noncomputable def asymptoticProfile (a u : ℝ) : ℝ :=
  Real.sqrt a * u

/-- The gap between the asymptotic profile and the original profile. -/
noncomputable def profileGap (a u : ℝ) : ℝ :=
  asymptoticProfile a u - curveProfile a u

/-- Derivative formula for the original profile on its positive interior branch. -/
noncomputable def profileDerivative (a u : ℝ) : ℝ :=
  (a * u + 1 / (a * u ^ 3)) / curveProfile a u

/-- Excess of the profile derivative over the asymptotic slope. -/
noncomputable def slopeExcess (a u : ℝ) : ℝ :=
  profileDerivative a u - Real.sqrt a

/-- The dimensionless argument of the hyperbolic taper. -/
noncomputable def taperArgument (c u r : ℝ) : ℝ := c * u * r

/-- The squared-sech taper used in DOC-0007. -/
noncomputable def taperWeight (c u r : ℝ) : ℝ :=
  1 / Real.cosh (taperArgument c u r) ^ 2

/-- The coefficient b_a(u,w) in the radial derivative formula. -/
noncomputable def radialIncrement (a u c r : ℝ) : ℝ :=
  slopeExcess a u +
    2 * taperArgument c u r * profileGap a u *
      Real.tanh (taperArgument c u r) / u

/-- The extra spatial coordinate of the proposed immersion. -/
noncomputable def surfaceHeight (a u c r : ℝ) : ℝ :=
  asymptoticProfile a u - profileGap a u * taperWeight c u r

/-- The radial derivative prescribed by the analytic immersion formula. -/
noncomputable def heightU (a u c r : ℝ) : ℝ :=
  Real.sqrt a + taperWeight c u r * radialIncrement a u c r

/-- The hyperbolic-radial derivative prescribed by the analytic immersion formula. -/
noncomputable def heightR (a u c r : ℝ) : ℝ :=
  2 * c * u * profileGap a u * taperWeight c u r *
    Real.tanh (taperArgument c u r)

/-- Determinant of the induced metric in the two radial variables (u,r). -/
noncomputable def radialGramDeterminant (a u c r : ℝ) : ℝ :=
  u ^ 2 * (heightU a u c r ^ 2 - 1) - heightR a u c r ^ 2

/-- Factored form of the same determinant, with A and b left explicit. -/
noncomputable def radialGramDeterminantFactored (a u c r : ℝ) : ℝ :=
  u ^ 2 * (
    a - 1
      + 2 * Real.sqrt a * taperWeight c u r * radialIncrement a u c r
      + taperWeight c u r ^ 2 *
          (radialIncrement a u c r ^ 2
            - 4 * c ^ 2 * profileGap a u ^ 2
                * Real.tanh (taperArgument c u r) ^ 2))

/-- At zero hyperbolic radius, the proposed surface recovers the original curve. -/
theorem surfaceHeight_center (a u c : ℝ) :
    surfaceHeight a u c 0 = curveProfile a u := by
  unfold surfaceHeight profileGap asymptoticProfile taperWeight taperArgument
  simp [Real.cosh_zero]
  <;> ring

/--
The induced radial Gram determinant admits an exact algebraic factorization.
This is the first Lean-checked bridge to the DOC-0007 geometry; positivity is
proved separately in the analytic draft and remains to be formalized.
-/
theorem radialGramDeterminant_factorization {a u c r : ℝ}
    (ha : 0 ≤ a) :
    radialGramDeterminant a u c r =
      radialGramDeterminantFactored a u c r := by
  unfold radialGramDeterminant radialGramDeterminantFactored heightU heightR
    asymptoticProfile taperWeight radialIncrement taperArgument
  rw [Real.sq_sqrt ha]
  ring

end CosmologicalModel.CurveGeneratedHyperbolic
