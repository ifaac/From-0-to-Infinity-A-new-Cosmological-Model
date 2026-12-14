import Mathlib
import CosmologicalModel.CurveGeneratedHyperbolic

/-!
# Signed-y continuation of the Gaussian-tapered hypersurface (development)

The signed coordinate s is the height on the central meridian.  The radius
U_a(s) is obtained by solving the original curve for u in terms of s^2.

For s >= 0, the height below is exactly the existing Gaussian-tapered sheet.
For s < 0, the first trial uses a flat turnover to the negative-Z reflected
asymptotic profile while keeping the central meridian signed.  This is a
diagnostic prototype, not a proposed completed model: the turnover creates
an order-one height change in a meridian layer whose width shrinks like
exp(-r^2/a).  At a = 1 this is expected to leave a non-decaying contribution
to the radial volume integral, so the finite critical-volume property is not
preserved by this trial.

IMPORTANT: this module formalizes the signed meridian identities and the
nonnegative-sheet matching only.  It does not assert global smoothness across
the join, spacelikeness, positive definiteness, finite critical volume, or
infinite supercritical volume.  Those are explicit remaining proof goals.
-/

namespace CosmologicalModel.SignedYSurface

open CosmologicalModel.CurveGeneratedHyperbolic

/-- The positive dimensionless solution of y - 1/y = s^2. -/
noncomputable def signedYDimensionless (s : ℝ) : ℝ :=
  (s ^ 2 + Real.sqrt (s ^ 4 + 4)) / 2

/-- The original hyperbolic meridian radius, now parameterized by signed y. -/
noncomputable def signedYRadius (a s : ℝ) : ℝ :=
  Real.sqrt (signedYDimensionless s / a)

/-- The asymptotic-profile radius sqrt(a) U_a(s). -/
noncomputable def signedYAsymptoticRadius (s : ℝ) : ℝ :=
  Real.sqrt (signedYDimensionless s)

/-- Gaussian taper expressed in signed-meridian coordinates. -/
noncomputable def signedYTaperWeight (a s r : ℝ) : ℝ :=
  Real.exp (-((signedYRadius a s * r) ^ 2))

/-- The boundary Gaussian at the central-meridian endpoint U_a(0). -/
noncomputable def signedYBoundaryWeight (a r : ℝ) : ℝ :=
  Real.exp (-(r ^ 2 / a))

/-- A flat one-sided switch.  It equals one at and to the left of zero, and
decays to zero as its positive argument grows. -/
noncomputable def signedYTurnover (t : ℝ) : ℝ :=
  if 0 < t then
    Real.exp (-(t ^ 4 * Real.exp (-(1 / t ^ 2))))
  else
    1

/-- The signed-y height of the candidate complete tapered hypersurface.

On s >= 0 this is exactly the original positive sheet after the substitution
u = U_a(s).  On s < 0 the factor 2 rho - 1 changes the off-axis asymptotic
profile from positive to negative, while the central axis remains Z = s.
This explicit switch is known only as a diagnostic candidate; its critical
volume behavior is not claimed to match the original finite-volume result.
-/
noncomputable def signedYSurfaceHeight (a s r : ℝ) : ℝ :=
  let U := signedYRadius a s
  let g := signedYAsymptoticRadius s
  let A := signedYTaperWeight a s r
  if 0 ≤ s then
    s * A + g * (1 - A)
  else
    s * A + g * (1 - A) *
      (2 * signedYTurnover (-s / signedYBoundaryWeight a r) - 1)

/-- The candidate's radial Gram determinant in the global (s,r) chart.
Its strict positivity is not yet proved. -/
noncomputable def signedYRadialGramDeterminant (a s r : ℝ) : ℝ :=
  signedYRadius a s ^ 2 *
      (deriv (fun z : ℝ => signedYSurfaceHeight a z r) s ^ 2
        - deriv (signedYRadius a) s ^ 2)
    - deriv (signedYRadius a) s ^ 2 *
        deriv (signedYSurfaceHeight a s) r ^ 2

/-- The dimensionless inverse-meridian coordinate is strictly positive. -/
theorem signedYDimensionless_pos (s : ℝ) :
    0 < signedYDimensionless s := by
  unfold signedYDimensionless
  positivity

/-- The signed-y radius is strictly positive for every positive a. -/
theorem signedYRadius_pos {a s : ℝ} (ha : 0 < a) :
    0 < signedYRadius a s := by
  unfold signedYRadius
  apply Real.sqrt_pos.2
  exact div_pos (signedYDimensionless_pos s) ha

/-- The defining dimensionless variable solves y - 1/y = s^2. -/
theorem signedYDimensionless_sub_inv (s : ℝ) :
    signedYDimensionless s - 1 / signedYDimensionless s = s ^ 2 := by
  let q : ℝ := s ^ 2
  let h : ℝ := Real.sqrt (q ^ 2 + 4)
  have hh : h ^ 2 = q ^ 2 + 4 := by
    dsimp [h]
    exact Real.sq_sqrt (by positivity)
  have hy : 0 < (q + h) / 2 := by
    dsimp [h]
    positivity
  have hrecip : 1 / ((q + h) / 2) = (h - q) / 2 := by
    apply (div_eq_iff (by positivity : (q + h) / 2 ≠ 0)).2
    nlinarith [hh]
  dsimp [q, h] at hrecip
  have hpow : (s ^ 2) ^ 2 = s ^ 4 := by ring
  rw [hpow] at hrecip
  unfold signedYDimensionless
  rw [hrecip]
  ring

/-- The signed-y radius recovers the original squared-curve radicand. -/
theorem signedYRadius_radicand {a s : ℝ} (ha : 0 < a) :
    a * signedYRadius a s ^ 2 -
      1 / (a * signedYRadius a s ^ 2) = s ^ 2 := by
  have hdim := signedYDimensionless_sub_inv s
  have hpos := signedYDimensionless_pos s
  have hsq :
      signedYRadius a s ^ 2 = signedYDimensionless s / a := by
    unfold signedYRadius
    exact Real.sq_sqrt (le_of_lt (div_pos hpos ha))
  rw [hsq]
  have hden : a * (signedYDimensionless s / a) =
      signedYDimensionless s := by
    field_simp [ha.ne']
  rw [hden]
  exact hdim

/-- The original positive curve profile at U_a(s) is |s|. -/
theorem curveProfile_signedYRadius {a s : ℝ} (ha : 0 < a) :
    curveProfile a (signedYRadius a s) = |s| := by
  unfold curveProfile
  rw [signedYRadius_radicand ha]
  rw [Real.sqrt_sq_eq_abs]

/-- The signed-y radius is even. -/
theorem signedYRadius_even {a s : ℝ} :
    signedYRadius a (-s) = signedYRadius a s := by
  unfold signedYRadius signedYDimensionless
  congr 1 <;> ring

/-- The signed-y radius is infinitely differentiable for positive a. -/
theorem signedYRadius_contDiff {a : ℝ} (ha : 0 < a) :
    ContDiff ℝ ⊤ (signedYRadius a) := by
  have hroot :
      ContDiff ℝ ⊤ (fun s : ℝ => Real.sqrt (s ^ 4 + 4)) := by
    apply ContDiff.sqrt
    · fun_prop
    · intro s
      positivity
  have hdim : ContDiff ℝ ⊤ (signedYDimensionless) := by
    unfold signedYDimensionless
    fun_prop
  have hquot :
      ContDiff ℝ ⊤ (fun s : ℝ => signedYDimensionless s / a) := by
    exact hdim.div_const a
  unfold signedYRadius
  apply ContDiff.sqrt hquot
  intro s
  exact ne_of_gt (div_pos (signedYDimensionless_pos s) ha)

/-- The signed asymptotic radius equals one at the join. -/
theorem signedYAsymptoticRadius_zero :
    signedYAsymptoticRadius 0 = 1 := by
  norm_num [signedYAsymptoticRadius, signedYDimensionless]

/-- At the hyperbolic centre, the candidate is exactly the signed meridian. -/
theorem signedYSurfaceHeight_on_axis (a s : ℝ) :
    signedYSurfaceHeight a s 0 = s := by
  by_cases hs : 0 ≤ s
  · simp [signedYSurfaceHeight, signedYTaperWeight, hs]
  · simp [signedYSurfaceHeight, signedYTaperWeight, hs]

/-- The signed dimensionless radius is one at the join. -/
theorem signedYDimensionless_zero : signedYDimensionless 0 = 1 := by
  norm_num [signedYDimensionless]

/-- At s = 0, both sides are designed to meet at the existing finite
boundary height, expressed using U_a(0). -/
theorem signedYSurfaceHeight_at_join (a r : ℝ) :
    signedYSurfaceHeight a 0 r =
      1 - Real.exp (-(signedYRadius a 0 * r) ^ 2) := by
  simp [signedYSurfaceHeight, signedYTaperWeight,
    signedYAsymptoticRadius_zero]

/-- On the nonnegative signed-y half, the candidate uses the original
Gaussian interpolation formula. -/
theorem signedYSurfaceHeight_nonneg (a s r : ℝ) (hs : 0 ≤ s) :
    signedYSurfaceHeight a s r =
      s * signedYTaperWeight a s r
        + signedYAsymptoticRadius s *
            (1 - signedYTaperWeight a s r) := by
  simp [signedYSurfaceHeight, hs]

/-- The signed asymptotic radius is the original asymptotic profile
evaluated at U_a(s). -/
theorem signedYAsymptoticRadius_eq_profile {a s : ℝ} (ha : 0 < a) :
    asymptoticProfile a (signedYRadius a s) =
      signedYAsymptoticRadius s := by
  unfold asymptoticProfile signedYRadius signedYAsymptoticRadius
  have hy : 0 < signedYDimensionless s :=
    signedYDimensionless_pos s
  have hleft :
      0 < Real.sqrt a * Real.sqrt (signedYDimensionless s / a) :=
    mul_pos (Real.sqrt_pos.2 ha)
      (Real.sqrt_pos.2 (div_pos hy ha))
  have hright : 0 < Real.sqrt (signedYDimensionless s) :=
    Real.sqrt_pos.2 hy
  have hsq :
      (Real.sqrt a * Real.sqrt (signedYDimensionless s / a)) ^ 2 =
        Real.sqrt (signedYDimensionless s) ^ 2 := by
    rw [mul_pow, Real.sq_sqrt (le_of_lt ha),
      Real.sq_sqrt (le_of_lt (div_pos hy ha)),
      Real.sq_sqrt (le_of_lt hy)]
    field_simp [ha.ne']
    <;> ring
  nlinarith

/-- On s >= 0, the signed-y surface is exactly the original DOC-0007
Gaussian-tapered height after the inverse-meridian substitution u=U_a(s). -/
theorem signedYSurfaceHeight_eq_original {a s r : ℝ}
    (ha : 0 < a) (hs : 0 ≤ s) :
    signedYSurfaceHeight a s r =
      surfaceHeight a (signedYRadius a s) r := by
  rw [signedYSurfaceHeight_nonneg a s r hs]
  unfold surfaceHeight profileGap
  rw [curveProfile_signedYRadius ha, abs_of_nonneg hs,
    signedYAsymptoticRadius_eq_profile ha]
  unfold taperWeight taperArgument signedYTaperWeight
  ring

end CosmologicalModel.SignedYSurface
