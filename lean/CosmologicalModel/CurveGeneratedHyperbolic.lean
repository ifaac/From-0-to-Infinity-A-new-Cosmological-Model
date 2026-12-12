import CosmologicalModel.Length

/-!
# DOC-0007: curve-generated Gaussian-tapered hyperbolic hypersurfaces

This module starts the formalization of a family embedded in flat
higher-dimensional Minkowski space. The centre meridian is the original
curve y_a. Hyperbolic transverse coordinates are tapered by exp(-(u*r)^2).

Only definitions, the centre-section identity, and an exact algebraic
factorization of the induced radial determinant are formalized here.
Derivative, positivity, and improper-volume arguments remain to be proved.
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

/-- The Milne-hyperbolic radial variable multiplied by the meridian radius. -/
noncomputable def taperArgument (u r : ℝ) : ℝ := u * r

/-- Gaussian taper exp(-(u*r)^2). -/
noncomputable def taperWeight (u r : ℝ) : ℝ :=
  Real.exp (-(taperArgument u r) ^ 2)

/-- The coefficient b_a(u,r) in the radial derivative formula. -/
noncomputable def radialIncrement (a u r : ℝ) : ℝ :=
  slopeExcess a u +
    2 * profileGap a u * taperArgument u r ^ 2 / u

/-- The extra spatial coordinate of the proposed immersion. -/
noncomputable def surfaceHeight (a u r : ℝ) : ℝ :=
  asymptoticProfile a u - profileGap a u * taperWeight u r

/-- The derivative of the height in the meridian coordinate, as used in the metric. -/
noncomputable def heightU (a u r : ℝ) : ℝ :=
  Real.sqrt a + taperWeight u r * radialIncrement a u r

/-- The derivative of the height in the hyperbolic radial coordinate. -/
noncomputable def heightR (a u r : ℝ) : ℝ :=
  2 * u * profileGap a u * taperWeight u r * taperArgument u r

/-- Determinant of the induced metric in the two radial variables (u,r). -/
noncomputable def radialGramDeterminant (a u r : ℝ) : ℝ :=
  u ^ 2 * (heightU a u r ^ 2 - 1) - heightR a u r ^ 2

/-- Algebraically factored form of the same radial Gram determinant. -/
noncomputable def radialGramDeterminantFactored (a u r : ℝ) : ℝ :=
  u ^ 2 * (
    Real.sqrt a ^ 2 - 1
      + 2 * Real.sqrt a * taperWeight u r * radialIncrement a u r
      + taperWeight u r ^ 2 *
          (radialIncrement a u r ^ 2
            - 4 * profileGap a u ^ 2 * taperArgument u r ^ 2))

/-- At zero hyperbolic radius, the proposed surface recovers the original curve. -/
theorem surfaceHeight_center (a u : ℝ) :
    surfaceHeight a u 0 = curveProfile a u := by
  unfold surfaceHeight profileGap asymptoticProfile taperWeight taperArgument
  simp [Real.exp_zero]
  <;> ring

/--
The induced radial Gram determinant admits an exact algebraic Gaussian-taper
factorization. Positivity is a separate theorem and remains to be formalized.
-/
theorem radialGramDeterminant_factorization (a u r : ℝ) :
    radialGramDeterminant a u r =
      radialGramDeterminantFactored a u r := by
  unfold radialGramDeterminant radialGramDeterminantFactored heightU heightR
    taperWeight radialIncrement taperArgument
  ring

end CosmologicalModel.CurveGeneratedHyperbolic
