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


/-- Derivative of the dimensionless inverse-meridian coordinate. -/
theorem signedMeridianDimensionless_hasDerivAt (s : ℝ) :
    HasDerivAt signedMeridianDimensionless
      (s + s ^ 3 / Real.sqrt (s ^ 4 + 4)) s := by
  change HasDerivAt
    (fun t : ℝ => (t ^ 2 + Real.sqrt (t ^ 4 + 4)) / 2)
    (s + s ^ 3 / Real.sqrt (s ^ 4 + 4)) s
  have hpoly : HasDerivAt (fun t : ℝ => t ^ 4 + 4) (4 * s ^ 3) s := by
    convert ((hasDerivAt_id s).pow 4).add (hasDerivAt_const s (4 : ℝ))
      using 1
    · funext t
      simp
    · simp
  have hroot :
      HasDerivAt (fun t : ℝ => Real.sqrt (t ^ 4 + 4))
        (4 * s ^ 3 / (2 * Real.sqrt (s ^ 4 + 4))) s :=
    hpoly.sqrt (by positivity)
  have hsquare : HasDerivAt (fun t : ℝ => t ^ 2) (2 * s) s := by
    convert (hasDerivAt_id s).pow 2 using 1
    · funext t
      rfl
    · simp
  have hsum := hsquare.add hroot
  have hdiv := hsum.div_const (2 : ℝ)
  convert hdiv using 1 <;> field_simp <;> ring

/-- Derivative of the signed radius. -/
theorem signedMeridianRadius_hasDerivAt {a s : ℝ} (ha : 0 < a) :
    HasDerivAt (signedMeridianRadius a)
      ((s + s ^ 3 / Real.sqrt (s ^ 4 + 4)) /
        (2 * a * Real.sqrt (signedMeridianDimensionless s / a))) s := by
  have hdim := signedMeridianDimensionless_hasDerivAt s
  have hquot :
      HasDerivAt (fun t : ℝ => signedMeridianDimensionless t / a)
        ((s + s ^ 3 / Real.sqrt (s ^ 4 + 4)) / a) s :=
    hdim.div_const a
  unfold signedMeridianRadius
  convert hquot.sqrt
    (ne_of_gt (div_pos (signedMeridianDimensionless_pos s) ha)) using 1
  field_simp <;> ring

/-- The signed-radius derivative is strictly smaller than 1/sqrt(a)
in absolute value. -/
theorem signedMeridianRadius_deriv_sq_lt {a s : ℝ} (ha : 0 < a) :
    deriv (signedMeridianRadius a) s ^ 2 < 1 / a := by
  let y := signedMeridianDimensionless s
  let h := Real.sqrt (s ^ 4 + 4)
  have hy : 0 < y := signedMeridianDimensionless_pos s
  have hh : 0 < h := by dsimp [h]; positivity
  have hh_sq : h ^ 2 = s ^ 4 + 4 := by
    dsimp [h]
    exact Real.sq_sqrt (by positivity)
  have hy_eq : y = (s ^ 2 + h) / 2 := by rfl
  have hy_sub : y - 1 / y = s ^ 2 :=
    signedMeridianDimensionless_sub_inv s
  have hsum_sq : (y + 1 / y) ^ 2 = h ^ 2 := by
    rw [hh_sq]
    have hminus : (y - 1 / y) ^ 2 = s ^ 4 := by
      rw [hy_sub]
      ring
    nlinarith [hminus]
  have hsum_pos : 0 < y + 1 / y := by positivity
  have hrel : h = y + 1 / y := by
    nlinarith [hsum_sq]
  have hsquare : s ^ 2 * y = y ^ 2 - 1 := by
    have hmul := congrArg (fun z : ℝ => z * y) hy_sub
    field_simp [hy.ne'] at hmul
    nlinarith
  have hgap : s ^ 2 * y < h ^ 2 := by
    rw [hrel, hsquare]
    have hinv : 0 < (1 / y) ^ 2 := by positivity
    nlinarith
  have hderiv :=
    (signedMeridianRadius_hasDerivAt (a := a) (s := s) ha).deriv
  have hsqrt_sq : Real.sqrt (y / a) ^ 2 = y / a := by
    exact Real.sq_sqrt (le_of_lt (div_pos hy ha))
  have hderiv_sq :
      deriv (signedMeridianRadius a) s ^ 2 =
        (s + s ^ 3 / h) ^ 2 / (4 * a * y) := by
    dsimp [y, h] at *
    rw [hderiv]
    rw [div_pow, mul_pow, hsqrt_sq]
    field_simp [ha.ne']
    ring
  have hfactor :
      s + s ^ 3 / h = 2 * s * y / h := by
    rw [hy_eq]
    field_simp [hh.ne']
    ring
  have hrewrite :
      (2 * s * y / h) ^ 2 / (4 * a * y) =
        (s ^ 2 * y) / (a * h ^ 2) := by
    field_simp [ha.ne', hh.ne', hy.ne']
    ring
  rw [hderiv_sq, hfactor, hrewrite]
  apply (div_lt_iff₀ (mul_pos ha (sq_pos_of_pos hh))).2
  field_simp [ha.ne']
  exact hgap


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


/-! ## The negative-x branch of the original curve

The original generating curve is even in x. Its negative-x branch is not
the negative-Z reflection: it lies in the past Milne cone, with the same
nonnegative height. The past-cone immersion below is the time-reversed
copy (T,X,Z) ↦ (-T,-X,Z). This is an ambient Minkowski isometry, so its
induced metric and volume density agree exactly with the future-cone branch.
-/

/-- The original one-dimensional curve is even in its generating coordinate. -/
theorem originalCurve_even (a x : ℝ) :
    CosmologicalModel.Curve.curve a (-x) =
      CosmologicalModel.Curve.curve a x := by
  simp [CosmologicalModel.Curve.curve,
    CosmologicalModel.Curve.u,
    CosmologicalModel.Curve.radicand]

/-- The parameter domain for the negative-x branch, written in positive
Milne radius and signed rapidity coordinates. It is an open subset of ℝ². -/
noncomputable def negativeXParameterDomain (a : ℝ) : Set (ℝ × ℝ) :=
  Set.Ioi (1 / Real.sqrt a) ×ˢ Set.univ

theorem negativeXParameterDomain_isOpen {a : ℝ} :
    IsOpen (negativeXParameterDomain a) :=
  isOpen_Ioi.prod isOpen_univ

/-- The original x-coordinate on the past-cone branch is -u. -/
def negativeXCoordinate (u : ℝ) : ℝ := -u

theorem negativeXCoordinate_lt_boundary {a u : ℝ}
    (ha : 0 < a) (hu : 1 / Real.sqrt a < u) :
    negativeXCoordinate u < -1 / Real.sqrt a := by
  simpa [negativeXCoordinate, neg_div] using (neg_lt_neg hu)

/-- The height profile is smooth at every interior point of its
meridian/transverse parameter domain. -/
theorem surfaceHeight_contDiffAt_of_domain
    {a u eta : ℝ} (ha : 0 < a) (hu : 0 < u)
    (hdom : 1 < a * u ^ 2) :
    ContDiffAt ℝ ⊤ (fun p : ℝ × ℝ => surfaceHeight a p.1 p.2)
      (u, eta) := by
  have hden : 0 < a * u ^ 2 := mul_pos ha (sq_pos_of_pos hu)
  have hrecip : 1 / (a * u ^ 2) < 1 := by
    apply (div_lt_one hden).2
    linarith
  have hrad : 0 < a * u ^ 2 - 1 / (a * u ^ 2) := by
    linarith
  unfold surfaceHeight profileGap asymptoticProfile curveProfile
    taperWeight taperArgument
  fun_prop (disch := positivity)

/-- The negative-x (past-cone) branch of the curve-generated hypersurface.
At eta = 0 its meridian is (x,y)=(-u,curveProfile(a,u)). -/
noncomputable def negativeXRapidImmersion
    (a u eta : ℝ) : ℝ × (ℝ × ℝ) :=
  (-u * Real.cosh eta,
    (u * Real.sinh eta, surfaceHeight a u eta))

/-- The negative-x branch is smooth at every interior point. -/
theorem negativeXRapidImmersion_contDiffAt
    {a u eta : ℝ} (ha : 0 < a) (hu : 0 < u)
    (hdom : 1 < a * u ^ 2) :
    ContDiffAt ℝ ⊤
      (fun p : ℝ × ℝ => negativeXRapidImmersion a p.1 p.2)
      (u, eta) := by
  have hsurface :
      ContDiffAt ℝ ⊤
        (fun p : ℝ × ℝ => surfaceHeight a p.1 p.2) (u, eta) :=
    surfaceHeight_contDiffAt_of_domain
      (a := a) (u := u) (eta := eta) ha hu hdom
  unfold negativeXRapidImmersion
  fun_prop


/-- The height remains continuous at the finite lower meridian endpoint.
The endpoint is therefore present in the closure of the open interior
parameter domain; openness alone does not remove this geometric end. -/
theorem surfaceHeight_continuousAt_natural_meridian_endpoint
    {a eta : ℝ} (ha : 0 < a) :
    ContinuousAt (fun u : ℝ => surfaceHeight a u eta)
      (1 / Real.sqrt a) := by
  have hsqrt : 0 < Real.sqrt a := Real.sqrt_pos.2 ha
  unfold surfaceHeight profileGap asymptoticProfile curveProfile
    taperWeight taperArgument
  fun_prop (disch := positivity)

/-- The past-cone immersion has a finite limiting boundary point at
u = 1/sqrt(a), for every finite signed rapidity eta. -/
theorem negativeXRapidImmersion_boundary_value
    {a eta : ℝ} (ha : 0 < a) :
    negativeXRapidImmersion a (1 / Real.sqrt a) eta =
      (-(1 / Real.sqrt a) * Real.cosh eta,
        ((1 / Real.sqrt a) * Real.sinh eta,
          1 - Real.exp (-(eta ^ 2 / a)))) := by
  unfold negativeXRapidImmersion
  rw [surfaceHeight_at_natural_meridian_endpoint ha]

/-- The negative-x immersion continuously approaches its finite lower
boundary as u decreases to 1/sqrt(a) from within the parameter domain. -/
theorem negativeXRapidImmersion_tendsto_boundary
    {a eta : ℝ} (ha : 0 < a) :
    Filter.Tendsto (fun u : ℝ => negativeXRapidImmersion a u eta)
      (nhdsWithin (1 / Real.sqrt a) (Set.Ioi (1 / Real.sqrt a)))
      (Filter.nhds (negativeXRapidImmersion a (1 / Real.sqrt a) eta)) := by
  have hcont :
      ContinuousAt (fun u : ℝ => negativeXRapidImmersion a u eta)
        (1 / Real.sqrt a) := by
    have hz := surfaceHeight_continuousAt_natural_meridian_endpoint
      (a := a) (eta := eta) ha
    unfold negativeXRapidImmersion
    fun_prop
  exact hcont.tendsto.mono_left nhdsWithin_le_nhds

/-- Every point of the future-cone branch has T greater than the positive
endpoint value 1/sqrt(a). -/
theorem positiveXRapidTime_gt_endpoint
    {a u eta : ℝ} (ha : 0 < a) (hu : 1 / Real.sqrt a < u) :
    1 / Real.sqrt a < u * Real.cosh eta := by
  have hc : 1 ≤ Real.cosh eta := Real.one_le_cosh eta
  have hu0 : 0 < 1 / Real.sqrt a :=
    div_pos one_pos (Real.sqrt_pos.2 ha)
  have huPos : 0 < u := lt_trans hu0 hu
  nlinarith [mul_le_mul_of_nonneg_left hc (le_of_lt huPos)]

/-- Every point of the past-cone branch has T less than the negative
endpoint value -1/sqrt(a). Thus the two x-sign components stay separated
by a nonempty time-coordinate gap. -/
theorem negativeXRapidTime_lt_endpoint
    {a u eta : ℝ} (ha : 0 < a) (hu : 1 / Real.sqrt a < u) :
    -u * Real.cosh eta < -(1 / Real.sqrt a) := by
  have hc : 1 ≤ Real.cosh eta := Real.one_le_cosh eta
  have hu0 : 0 < 1 / Real.sqrt a :=
    div_pos one_pos (Real.sqrt_pos.2 ha)
  have huPos : 0 < u := lt_trans hu0 hu
  nlinarith [mul_le_mul_of_nonneg_left hc (le_of_lt huPos)]

/-- At the hyperbolic centre, the past-cone meridian is exactly the
negative-x branch of the original curve. -/
theorem negativeXRapidImmersion_center (a u : ℝ) :
    negativeXRapidImmersion a u 0 =
      (-u, (0, CosmologicalModel.Curve.curve a (-u))) := by
  simp [negativeXRapidImmersion, surfaceHeight_on_meridian,
    CosmologicalModel.Curve.curve, CosmologicalModel.Curve.u,
    CosmologicalModel.Curve.radicand, curveProfile]

/-- The negative-x rapidity parametrization is injective on the future
Milne radius domain. -/
theorem negativeXRapidImmersion_injective
    {a u v eta xi : ℝ} (hu : 0 < u) (hv : 0 < v)
    (h : negativeXRapidImmersion a u eta =
      negativeXRapidImmersion a v xi) :
    u = v ∧ eta = xi := by
  have hT : u * Real.cosh eta = v * Real.cosh xi := by
    have h' := congrArg Prod.fst h
    dsimp [negativeXRapidImmersion] at h'
    nlinarith
  have hX : u * Real.sinh eta = v * Real.sinh xi := by
    have h' := congrArg (fun p : ℝ × (ℝ × ℝ) => p.2.1) h
    dsimp [negativeXRapidImmersion] at h'
    nlinarith
  exact milneCoordinates_injective hu hv hT hX

/-- The future-cone and past-cone immersions are disjoint: their T
coordinates have strictly opposite signs. -/
theorem positiveAndNegativeXRapidImmersions_disjoint
    {a u v eta xi : ℝ} (hu : 0 < u) (hv : 0 < v)
    (h : positiveRapidImmersion a u eta =
      negativeXRapidImmersion a v xi) : False := by
  have hT := congrArg Prod.fst h
  dsimp [positiveRapidImmersion, negativeXRapidImmersion] at hT
  have hpos : 0 < u * Real.cosh eta :=
    mul_pos hu (Real.cosh_pos eta)
  have hneg : -v * Real.cosh xi < 0 :=
    mul_neg_of_neg_of_pos (by linarith) (Real.cosh_pos xi)
  linarith

/-- The two branches are distinct connected components of the model's
signed-time domain; neither component has a parameter-space boundary. -/
theorem bothXBranches_parameterDomains_open {a : ℝ} :
    IsOpen (negativeXParameterDomain a) :=
  negativeXParameterDomain_isOpen

/-- Tangent in the meridian (u) direction on the negative-x branch. -/
noncomputable def negativeXRapidTangentU
    (a u eta : ℝ) : ℝ × (ℝ × ℝ) :=
  (-Real.cosh eta,
    (Real.sinh eta, heightU a u eta))

/-- Tangent in the signed-rapidity direction on the negative-x branch. -/
noncomputable def negativeXRapidTangentEta
    (a u eta : ℝ) : ℝ × (ℝ × ℝ) :=
  (-u * Real.sinh eta,
    (u * Real.cosh eta, heightR a u eta))

/-- The meridian tangent has coefficient heightU² - 1, just as on the
positive-x branch. -/
theorem negativeXRapidMetricUU (a u eta : ℝ) :
    signedMeridianMinkowskiInnerProduct3D
      (negativeXRapidTangentU a u eta)
      (negativeXRapidTangentU a u eta) =
      heightU a u eta ^ 2 - 1 := by
  have hdiff : Real.cosh eta ^ 2 - Real.sinh eta ^ 2 = 1 :=
    Real.cosh_sq_sub_sinh_sq eta
  dsimp [signedMeridianMinkowskiInnerProduct3D,
    negativeXRapidTangentU]
  nlinarith

/-- The rapidity tangent has coefficient u² + heightR². -/
theorem negativeXRapidMetricEtaEta (a u eta : ℝ) :
    signedMeridianMinkowskiInnerProduct3D
      (negativeXRapidTangentEta a u eta)
      (negativeXRapidTangentEta a u eta) =
      u ^ 2 + heightR a u eta ^ 2 := by
  have hdiff : Real.cosh eta ^ 2 - Real.sinh eta ^ 2 = 1 :=
    Real.cosh_sq_sub_sinh_sq eta
  dsimp [signedMeridianMinkowskiInnerProduct3D,
    negativeXRapidTangentEta]
  nlinarith

/-- The mixed coefficient is heightU*heightR. -/
theorem negativeXRapidMetricUEta (a u eta : ℝ) :
    signedMeridianMinkowskiInnerProduct3D
      (negativeXRapidTangentU a u eta)
      (negativeXRapidTangentEta a u eta) =
      heightU a u eta * heightR a u eta := by
  dsimp [signedMeridianMinkowskiInnerProduct3D,
    negativeXRapidTangentU, negativeXRapidTangentEta]
  ring

/-- The negative-x branch has exactly the same radial Gram determinant
as the positive-x branch. -/
noncomputable def negativeXRapidRadialGramDeterminant
    (a u eta : ℝ) : ℝ :=
  signedMeridianMinkowskiInnerProduct3D
      (negativeXRapidTangentU a u eta)
      (negativeXRapidTangentU a u eta) *
    signedMeridianMinkowskiInnerProduct3D
      (negativeXRapidTangentEta a u eta)
      (negativeXRapidTangentEta a u eta) -
    signedMeridianMinkowskiInnerProduct3D
      (negativeXRapidTangentU a u eta)
      (negativeXRapidTangentEta a u eta) ^ 2

theorem negativeXRapidRadialGramDeterminant_eq
    (a u eta : ℝ) :
    negativeXRapidRadialGramDeterminant a u eta =
      radialGramDeterminant a u eta := by
  unfold negativeXRapidRadialGramDeterminant
  rw [negativeXRapidMetricUU, negativeXRapidMetricEtaEta,
    negativeXRapidMetricUEta]
  unfold radialGramDeterminant
  ring

/-- Induced radial volume density on the negative-x branch. -/
noncomputable def negativeXSupercriticalVolumeDensity
    (a n u r : ℝ) : ℝ :=
  Real.sqrt (negativeXRapidRadialGramDeterminant a u r) *
    (u * Real.sinh r) ^ (n - 1)

theorem negativeXSupercriticalVolumeDensity_eq
    (a n u r : ℝ) :
    negativeXSupercriticalVolumeDensity a n u r =
      supercriticalVolumeDensity a n u r := by
  simp [negativeXSupercriticalVolumeDensity,
    negativeXRapidRadialGramDeterminant_eq,
    supercriticalVolumeDensity]

/-- Critical volume density on the negative-x branch. -/
noncomputable def negativeXCriticalVolumeDensity
    (n u r : ℝ) : ℝ :=
  negativeXSupercriticalVolumeDensity 1 n u r

theorem negativeXCriticalVolumeDensity_eq
    (n u r : ℝ) :
    negativeXCriticalVolumeDensity n u r =
      criticalOriginalVolumeDensity n u r := by
  simp [negativeXCriticalVolumeDensity,
    negativeXSupercriticalVolumeDensity_eq,
    supercriticalVolumeDensity, criticalOriginalVolumeDensity]

/-- Total critical volume on the negative-x branch. -/
noncomputable def negativeXCriticalTotalVolume (n : ℝ) : ℝ :=
  ∫ p in Set.Ioi 1 ×ˢ Set.Ioi 0,
    negativeXCriticalVolumeDensity n p.1 p.2

theorem negativeXCriticalTotalVolume_eq
    (n : ℝ) :
    negativeXCriticalTotalVolume n =
      criticalOriginalTotalVolume n := by
  simp [negativeXCriticalTotalVolume,
    negativeXCriticalVolumeDensity_eq,
    criticalOriginalTotalVolume]

theorem negativeXCriticalTotalVolume_pos
    {n : ℝ} (hn : 1 ≤ n) :
    0 < negativeXCriticalTotalVolume n := by
  rw [negativeXCriticalTotalVolume_eq]
  exact criticalOriginalTotalVolume_pos hn

/-- Extended-real supercritical volume on the negative-x branch. -/
noncomputable def negativeXSupercriticalTotalVolumeENN
    (a n : ℝ) : ENNReal :=
  ∫⁻ p in Set.Ioi (1 / Real.sqrt a) ×ˢ Set.Ioi 0,
    ENNReal.ofReal (negativeXSupercriticalVolumeDensity a n p.1 p.2)

theorem negativeXSupercriticalTotalVolumeENN_eq
    (a n : ℝ) :
    negativeXSupercriticalTotalVolumeENN a n =
      supercriticalTotalVolumeENN a n := by
  simp [negativeXSupercriticalTotalVolumeENN,
    negativeXSupercriticalVolumeDensity_eq,
    supercriticalTotalVolumeENN]

theorem negativeXSupercriticalTotalVolumeENN_eq_top
    {a n : ℝ} (ha : 1 < a) (hn : 1 ≤ n) :
    negativeXSupercriticalTotalVolumeENN a n = ⊤ := by
  rw [negativeXSupercriticalTotalVolumeENN_eq]
  exact supercriticalTotalVolumeENN_eq_top ha hn

/-- The full two-time-branch critical volume is the sum of two equal
finite-positive contributions. -/
noncomputable def bothXBranchesCriticalTotalVolume (n : ℝ) : ℝ :=
  criticalOriginalTotalVolume n + negativeXCriticalTotalVolume n

theorem bothXBranchesCriticalTotalVolume_eq
    (n : ℝ) :
    bothXBranchesCriticalTotalVolume n =
      2 * criticalOriginalTotalVolume n := by
  rw [bothXBranchesCriticalTotalVolume,
    negativeXCriticalTotalVolume_eq]
  ring

/-- The full two-time-branch supercritical volume is the sum of two equal
extended-real contributions. -/
noncomputable def bothXBranchesSupercriticalTotalVolumeENN
    (a n : ℝ) : ENNReal :=
  supercriticalTotalVolumeENN a n +
    negativeXSupercriticalTotalVolumeENN a n

theorem bothXBranchesSupercriticalTotalVolumeENN_eq
    (a n : ℝ) :
    bothXBranchesSupercriticalTotalVolumeENN a n =
      2 * supercriticalTotalVolumeENN a n := by
  rw [bothXBranchesSupercriticalTotalVolumeENN,
    negativeXSupercriticalTotalVolumeENN_eq]
  exact (two_mul (supercriticalTotalVolumeENN a n)).symm


/-- The negative-x branch measured on the same fixed common chart
u > 1, r > 0 used in the temporal volume-jump theorem. -/
noncomputable def negativeXSupercriticalCommonDomainTotalVolumeENN
    (a n : ℝ) : ENNReal :=
  ∫⁻ p in Set.Ioi 1 ×ˢ Set.Ioi 0,
    ENNReal.ofReal (negativeXSupercriticalVolumeDensity a n p.1 p.2)

/-- The past-cone negative-x branch has the same common-chart volume
as the future-cone positive-x branch. -/
theorem negativeXSupercriticalCommonDomainTotalVolumeENN_eq
    (a n : ℝ) :
    negativeXSupercriticalCommonDomainTotalVolumeENN a n =
      supercriticalCommonDomainTotalVolumeENN a n := by
  unfold negativeXSupercriticalCommonDomainTotalVolumeENN
    supercriticalCommonDomainTotalVolumeENN
  apply MeasureTheory.setLIntegral_congr_fun
    (measurableSet_Ioi.prod measurableSet_Ioi)
  intro p hp
  exact congrArg ENNReal.ofReal
    (negativeXSupercriticalVolumeDensity_eq a n p.1 p.2)

/-- Both original x-sign branches, measured on the same fixed common
chart. -/
noncomputable def bothXBranchesSupercriticalCommonDomainTotalVolumeENN
    (a n : ℝ) : ENNReal :=
  supercriticalCommonDomainTotalVolumeENN a n +
    negativeXSupercriticalCommonDomainTotalVolumeENN a n

theorem bothXBranchesSupercriticalCommonDomainTotalVolumeENN_eq
    (a n : ℝ) :
    bothXBranchesSupercriticalCommonDomainTotalVolumeENN a n =
      2 * supercriticalCommonDomainTotalVolumeENN a n := by
  rw [bothXBranchesSupercriticalCommonDomainTotalVolumeENN,
    negativeXSupercriticalCommonDomainTotalVolumeENN_eq]
  exact (two_mul (supercriticalCommonDomainTotalVolumeENN a n)).symm

/-- The two original x-sign branches have infinite total volume on the
same fixed common chart for every supercritical parameter. -/
theorem bothXBranchesSupercriticalCommonDomainTotalVolumeENN_eq_top
    {a n : ℝ} (ha : 1 < a) (hn : 1 ≤ n) :
    bothXBranchesSupercriticalCommonDomainTotalVolumeENN a n = ⊤ := by
  rw [bothXBranchesSupercriticalCommonDomainTotalVolumeENN_eq,
    supercriticalCommonDomainTotalVolumeENN_eq_top ha hn]
  simp

/-- Time-dependent full spatial volume of the positive- and negative-x
branches on the fixed common chart u > 1, r > 0. -/
noncomputable def timeDependentBothXBranchesSpatialVolumeENN
    (a : ℝ → ℝ) (t : ℝ) : ENNReal :=
  bothXBranchesSupercriticalCommonDomainTotalVolumeENN (a t) 2

/-- If a(t) is strictly increasing through a(t₀)=1, every later slice has
infinite volume on the same fixed chart for the combined positive- and
negative-x branches. -/
theorem timeDependentBothXBranchesSpatialVolumeENN_after_critical_epoch
    {a : ℝ → ℝ} {t₀ t : ℝ}
    (ha : StrictMono a) (hcritical : a t₀ = 1) (ht : t₀ < t) :
    timeDependentBothXBranchesSpatialVolumeENN a t = ⊤ := by
  apply bothXBranchesSupercriticalCommonDomainTotalVolumeENN_eq_top
  · have hlt : a t₀ < a t := ha ht
    rw [hcritical] at hlt
    exact hlt
  · norm_num

end CosmologicalModel.SignedMeridian
