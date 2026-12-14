import CosmologicalModel.CurveGeneratedHyperbolic

/-!
# Signed meridian parameterization (development draft)

The positive meridian and its Z-reflection can be parameterized by one signed
height coordinate s.  The radius U_a(s) is even and smooth-looking, while the
ambient Z-coordinate is exactly s.  This file starts with the algebraic
identities; it does not yet claim a completed higher-dimensional immersion.
-/

namespace CosmologicalModel.SignedMeridian

open CosmologicalModel.CurveGeneratedHyperbolic

/-- The positive dimensionless variable y = a U_a(s)^2 solving y - 1/y = s^2. -/
noncomputable def signedMeridianDimensionless (s : ℝ) : ℝ :=
  (s ^ 2 + Real.sqrt (s ^ 4 + 4)) / 2

/-- The radius coordinate obtained by solving the original curve for u
in terms of its signed height s. -/
noncomputable def signedMeridianRadius (a s : ℝ) : ℝ :=
  Real.sqrt (signedMeridianDimensionless s / a)

/-- The dimensionless variable is strictly positive. -/
theorem signedMeridianDimensionless_pos (s : ℝ) :
    0 < signedMeridianDimensionless s := by
  unfold signedMeridianDimensionless
  positivity

/-- The signed radius is strictly positive for every positive parameter. -/
theorem signedMeridianRadius_pos {a s : ℝ} (ha : 0 < a) :
    0 < signedMeridianRadius a s := by
  unfold signedMeridianRadius
  apply Real.sqrt_pos.2
  exact div_pos (signedMeridianDimensionless_pos s) ha

/-- The defining dimensionless variable solves y - 1/y = s^2. -/
theorem signedMeridianDimensionless_sub_inv (s : ℝ) :
    signedMeridianDimensionless s -
      1 / signedMeridianDimensionless s = s ^ 2 := by
  let q : ℝ := s ^ 2
  let h : ℝ := Real.sqrt (q ^ 2 + 4)
  have hq : 0 ≤ q := by positivity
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
  unfold signedMeridianDimensionless
  rw [hrecip]
  ring

/-- The signed radius recovers the original squared-curve radicand exactly. -/
theorem signedMeridianRadius_radicand {a s : ℝ} (ha : 0 < a) :
    a * signedMeridianRadius a s ^ 2 -
      1 / (a * signedMeridianRadius a s ^ 2) = s ^ 2 := by
  have hdim := signedMeridianDimensionless_sub_inv s
  have hpos := signedMeridianDimensionless_pos s
  have hsq :
      signedMeridianRadius a s ^ 2 =
        signedMeridianDimensionless s / a := by
    unfold signedMeridianRadius
    exact Real.sq_sqrt (le_of_lt (div_pos hpos ha))
  rw [hsq]
  have hden : a * (signedMeridianDimensionless s / a) =
      signedMeridianDimensionless s := by
    field_simp [ha.ne']
  rw [hden]
  exact hdim

/-- The original curve profile evaluated at the signed radius is |s|.
For s > 0 this is the original positive meridian; for s < 0 it is the
Z-reflected copy. -/
theorem curveProfile_signedMeridianRadius {a s : ℝ} (ha : 0 < a) :
    curveProfile a (signedMeridianRadius a s) = |s| := by
  unfold curveProfile
  rw [signedMeridianRadius_radicand ha]
  rw [Real.sqrt_sq_eq_abs]

/-- The signed radius is even in its signed-height coordinate. -/
theorem signedMeridianRadius_even {a s : ℝ} :
    signedMeridianRadius a (-s) = signedMeridianRadius a s := by
  unfold signedMeridianRadius signedMeridianDimensionless
  congr 1 <;> ring


/-- The signed radius is infinitely differentiable for every positive a.
This gives a smooth one-dimensional join at s = 0. -/
theorem signedMeridianRadius_contDiff {a : ℝ} (ha : 0 < a) :
    ContDiff ℝ ⊤ (signedMeridianRadius a) := by
  have hroot : ContDiff ℝ ⊤ (fun s : ℝ => Real.sqrt (s ^ 4 + 4)) := by
    apply ContDiff.sqrt
    · fun_prop
    · intro s
      positivity
  have hdim : ContDiff ℝ ⊤ (signedMeridianDimensionless) := by
    unfold signedMeridianDimensionless
    fun_prop
  have hquot :
      ContDiff ℝ ⊤ (fun s : ℝ => signedMeridianDimensionless s / a) := by
    exact hdim.div_const a
  unfold signedMeridianRadius
  apply ContDiff.sqrt hquot
  intro s
  exact ne_of_gt (div_pos (signedMeridianDimensionless_pos s) ha)


/-! ## Edge-free reference immersion in 2+1 Minkowski space

The following baseline uses the signed height s and signed rapidity eta as
global real coordinates. It joins the positive and negative height meridians
at s = 0 without a boundary. This untapered reference immersion is spacelike
provided |U'_a(s)| < 1, but its full hyperbolic transverse area is infinite;
it is a geometric baseline, not yet a replacement for the finite-volume
Gaussian-tapered construction.
-/

/-- Untapered signed-height immersion in 2+1-dimensional Minkowski space. -/
noncomputable def signedMeridianReferenceImmersion
    (a s eta : ℝ) : ℝ × (ℝ × ℝ) :=
  (signedMeridianRadius a s * Real.cosh eta,
    (signedMeridianRadius a s * Real.sinh eta, s))

/-- The reference immersion is infinitely smooth on the whole signed
coordinate plane. -/
theorem signedMeridianReferenceImmersion_contDiff
    {a : ℝ} (ha : 0 < a) :
    ContDiff ℝ ⊤
      (fun p : ℝ × ℝ =>
        signedMeridianReferenceImmersion a p.1 p.2) := by
  have hU : ContDiff ℝ ⊤ (signedMeridianRadius a) :=
    signedMeridianRadius_contDiff ha
  unfold signedMeridianReferenceImmersion
  fun_prop

/-- The reference immersion is globally injective in its signed meridian
and signed rapidity coordinates. -/
theorem signedMeridianReferenceImmersion_injective
    {a s t eta xi : ℝ} (ha : 0 < a)
    (h : signedMeridianReferenceImmersion a s eta =
      signedMeridianReferenceImmersion a t xi) :
    s = t ∧ eta = xi := by
  have hs : s = t := by
    simpa [signedMeridianReferenceImmersion] using
      congrArg (fun p : ℝ × (ℝ × ℝ) => p.2.2) h
  subst t
  have hT :
      signedMeridianRadius a s * Real.cosh eta =
        signedMeridianRadius a s * Real.cosh xi := by
    simpa [signedMeridianReferenceImmersion] using congrArg Prod.fst h
  have hX :
      signedMeridianRadius a s * Real.sinh eta =
        signedMeridianRadius a s * Real.sinh xi := by
    simpa [signedMeridianReferenceImmersion] using
      congrArg (fun p : ℝ × (ℝ × ℝ) => p.2.1) h
  rcases milneCoordinates_injective
      (signedMeridianRadius_pos ha) (signedMeridianRadius_pos ha) hT hX with
    ⟨_, heta⟩
  exact ⟨rfl, heta⟩

/-- Minkowski inner product with signature (-,+,+) in nested Cartesian
coordinates (T,(X,Z)). -/
def signedMeridianMinkowskiInnerProduct3D
    (v w : ℝ × (ℝ × ℝ)) : ℝ :=
  -v.1 * w.1 + v.2.1 * w.2.1 + v.2.2 * w.2.2

/-- Signed-meridian coordinate tangent, written using the derivative of
the smooth radius function. -/
noncomputable def signedMeridianReferenceTangentS
    (a s eta : ℝ) : ℝ × (ℝ × ℝ) :=
  (deriv (signedMeridianRadius a) s * Real.cosh eta,
    (deriv (signedMeridianRadius a) s * Real.sinh eta, 1))

/-- Signed-rapidity coordinate tangent of the reference immersion. -/
noncomputable def signedMeridianReferenceTangentEta
    (a s eta : ℝ) : ℝ × (ℝ × ℝ) :=
  (signedMeridianRadius a s * Real.sinh eta,
    (signedMeridianRadius a s * Real.cosh eta, 0))

/-- The meridian tangent has squared Minkowski norm 1 - U'_a(s)^2. -/
theorem signedMeridianReferenceMetricSS (a s eta : ℝ) :
    signedMeridianMinkowskiInnerProduct3D
      (signedMeridianReferenceTangentS a s eta)
      (signedMeridianReferenceTangentS a s eta) =
      1 - deriv (signedMeridianRadius a) s ^ 2 := by
  have hdiff :
      Real.sinh eta ^ 2 - Real.cosh eta ^ 2 = -1 := by
    nlinarith [Real.cosh_sq_sub_sinh_sq eta]
  dsimp [signedMeridianMinkowskiInnerProduct3D,
    signedMeridianReferenceTangentS]
  calc
    -(deriv (signedMeridianRadius a) s * Real.cosh eta) *
        (deriv (signedMeridianRadius a) s * Real.cosh eta)
      + (deriv (signedMeridianRadius a) s * Real.sinh eta) *
        (deriv (signedMeridianRadius a) s * Real.sinh eta) + 1 * 1
        = 1 + deriv (signedMeridianRadius a) s ^ 2 *
            (Real.sinh eta ^ 2 - Real.cosh eta ^ 2) := by ring
    _ = 1 - deriv (signedMeridianRadius a) s ^ 2 := by rw [hdiff]; ring

/-- The rapidity tangent has squared Minkowski norm U_a(s)^2. -/
theorem signedMeridianReferenceMetricEtaEta (a s eta : ℝ) :
    signedMeridianMinkowskiInnerProduct3D
      (signedMeridianReferenceTangentEta a s eta)
      (signedMeridianReferenceTangentEta a s eta) =
      signedMeridianRadius a s ^ 2 := by
  have hdiff :
      Real.cosh eta ^ 2 - Real.sinh eta ^ 2 = 1 :=
    Real.cosh_sq_sub_sinh_sq eta
  dsimp [signedMeridianMinkowskiInnerProduct3D,
    signedMeridianReferenceTangentEta]
  calc
    -(signedMeridianRadius a s * Real.sinh eta) *
        (signedMeridianRadius a s * Real.sinh eta)
      + (signedMeridianRadius a s * Real.cosh eta) *
        (signedMeridianRadius a s * Real.cosh eta) + 0 * 0
        = signedMeridianRadius a s ^ 2 *
            (Real.cosh eta ^ 2 - Real.sinh eta ^ 2) := by ring
    _ = signedMeridianRadius a s ^ 2 := by rw [hdiff]; ring

/-- The meridian and rapidity coordinate tangents are orthogonal. -/
theorem signedMeridianReferenceMetricSEta (a s eta : ℝ) :
    signedMeridianMinkowskiInnerProduct3D
      (signedMeridianReferenceTangentS a s eta)
      (signedMeridianReferenceTangentEta a s eta) = 0 := by
  dsimp [signedMeridianMinkowskiInnerProduct3D,
    signedMeridianReferenceTangentS, signedMeridianReferenceTangentEta]
  ring

/-- The reference pullback metric is positive definite whenever
|U'_a(s)| < 1. -/
noncomputable def signedMeridianReferenceQuadraticForm
    (a s ds deta : ℝ) : ℝ :=
  (1 - deriv (signedMeridianRadius a) s ^ 2) * ds ^ 2
    + signedMeridianRadius a s ^ 2 * deta ^ 2

theorem signedMeridianReferenceQuadraticForm_pos
    {a s ds deta : ℝ} (ha : 0 < a)
    (hderiv : deriv (signedMeridianRadius a) s ^ 2 < 1)
    (hnonzero : ds ≠ 0 ∨ deta ≠ 0) :
    0 < signedMeridianReferenceQuadraticForm a s ds deta := by
  have hss :
      0 < 1 - deriv (signedMeridianRadius a) s ^ 2 := by linarith
  have hrr : 0 < signedMeridianRadius a s ^ 2 :=
    sq_pos_of_ne_zero (signedMeridianRadius_pos ha).ne'
  rcases hnonzero with hds | hdeta
  · have hfirst :
        0 < (1 - deriv (signedMeridianRadius a) s ^ 2) * ds ^ 2 :=
      mul_pos hss (sq_pos_of_ne_zero hds)
    have hsecond :
        0 ≤ signedMeridianRadius a s ^ 2 * deta ^ 2 := by positivity
    unfold signedMeridianReferenceQuadraticForm
    linarith
  · have hfirst :
        0 ≤ (1 - deriv (signedMeridianRadius a) s ^ 2) * ds ^ 2 := by
      positivity
    have hsecond :
        0 < signedMeridianRadius a s ^ 2 * deta ^ 2 :=
      mul_pos hrr (sq_pos_of_ne_zero hdeta)
    unfold signedMeridianReferenceQuadraticForm
    linarith

end CosmologicalModel.SignedMeridian
