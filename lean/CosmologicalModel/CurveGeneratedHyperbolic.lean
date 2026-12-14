import CosmologicalModel.Length

/-!
# DOC-0007: curve-generated Gaussian-tapered hyperbolic hypersurfaces

This module formalizes foundational geometry for a family embedded in
flat higher-dimensional Minkowski space. The centre meridian is the original
curve y_a. Hyperbolic transverse coordinates are tapered by exp(-(u*r)^2).

Lean verifies the centre-section identity, the exact radial Gram determinant
factorization, the profile-gap and slope-excess inequalities, the derivative
identities for the profile, Gaussian taper, and immersion height, strict
positivity of the radial Gram determinant, positive definiteness of the
two-coordinate radial metric block, and critical integrability of the slope
excess and its square root. The higher-dimensional improper-volume
classification, smooth-centre/global-embedding questions, curvature, and
spacetime-foliation questions remain separate targets.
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

/--
On the meridian axis r = 0, the Gaussian-tapered height is exactly the
original generating curve for every parameter a. Thus changing a changes
the meridian only through the original curve law, not through an additional
three-dimensional deformation.
-/
theorem surfaceHeight_on_meridian (a u : ℝ) :
    surfaceHeight a u 0 = curveProfile a u := by
  simp [surfaceHeight, profileGap, asymptoticProfile,
    taperWeight, taperArgument]

/-- The meridian tangent agrees exactly with the derivative of the
original generating curve. -/
theorem heightU_on_meridian (a u : ℝ) :
    heightU a u 0 = profileDerivative a u := by
  simp [heightU, radialIncrement, taperWeight, taperArgument, slopeExcess]

/-- The radial derivative vanishes on the meridian axis. -/
theorem heightR_on_meridian (a u : ℝ) :
    heightR a u 0 = 0 := by
  simp [heightR, taperArgument]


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


/-- The square-root radicand is positive on the interior branch. -/
theorem curveProfile_radicand_pos {a u : ℝ}
    (ha : 0 < a) (hu : 0 < u) (hdom : 1 < a * u ^ 2) :
    0 < a * u ^ 2 - 1 / (a * u ^ 2) := by
  have hp : 0 < a * u ^ 2 := mul_pos ha (sq_pos_of_pos hu)
  have hsq : 1 < (a * u ^ 2) * (a * u ^ 2) := by
    nlinarith [sq_nonneg (a * u ^ 2 - 1)]
  have hinv : 1 / (a * u ^ 2) < a * u ^ 2 :=
    (div_lt_iff₀ hp).2 hsq
  linarith

/-- The asymptotic profile is the square root of the corresponding squared radius. -/
theorem asymptoticProfile_eq_sqrt_product {a u : ℝ}
    (ha : 0 < a) (hu : 0 < u) :
    asymptoticProfile a u = Real.sqrt (a * u ^ 2) := by
  unfold asymptoticProfile
  have hu' : Real.sqrt (u ^ 2) = u := by
    rw [Real.sqrt_sq_eq_abs, abs_of_pos hu]
  calc
    Real.sqrt a * u = Real.sqrt a * Real.sqrt (u ^ 2) := by rw [hu']
    _ = Real.sqrt (a * u ^ 2) := by
      rw [← Real.sqrt_mul (le_of_lt ha)]

/-- The profile gap is strictly positive on the interior branch. -/
theorem profileGap_pos {a u : ℝ}
    (ha : 0 < a) (hu : 0 < u) (hdom : 1 < a * u ^ 2) :
    0 < profileGap a u := by
  have hrad := curveProfile_radicand_pos ha hu hdom
  have hradlt : a * u ^ 2 - 1 / (a * u ^ 2) < a * u ^ 2 := by
    have hrecip : 0 < 1 / (a * u ^ 2) := by positivity
    linarith
  unfold profileGap
  rw [asymptoticProfile_eq_sqrt_product ha hu]
  unfold curveProfile
  exact sub_pos.mpr (Real.sqrt_lt_sqrt (le_of_lt hrad) hradlt)


/--
For each fixed positive meridian coordinate u, the original generating
curve is strictly increasing with the parameter a on its admissible domain.
Thus the meridian moves according to the original curve law as a grows.
-/
theorem curveProfile_strictMono_parameter
    {a₁ a₂ u : ℝ} (hu : 0 < u) (ha₁ : 0 < a₁)
    (haa : a₁ < a₂) (hdom : 1 < a₁ * u ^ 2) :
    curveProfile a₁ u < curveProfile a₂ u := by
  have ha₂ : 0 < a₂ := by linarith
  have hdom₂ : 1 < a₂ * u ^ 2 := by
    nlinarith [sq_pos_of_pos hu]
  have hx : 0 < a₁ * u ^ 2 := by positivity
  have hy : 0 < a₂ * u ^ 2 := by positivity
  have hxy : a₁ * u ^ 2 < a₂ * u ^ 2 := by
    nlinarith [sq_pos_of_pos hu]
  have hinv :
      1 / (a₂ * u ^ 2) < 1 / (a₁ * u ^ 2) := by
    apply (div_lt_div_iff₀ hy hx).2
    nlinarith
  have hrad₁ := curveProfile_radicand_pos ha₁ hu hdom
  have hrad₂ := curveProfile_radicand_pos ha₂ hu hdom₂
  have hradlt :
      a₁ * u ^ 2 - 1 / (a₁ * u ^ 2) <
        a₂ * u ^ 2 - 1 / (a₂ * u ^ 2) := by
    linarith
  unfold curveProfile
  exact Real.sqrt_lt_sqrt (le_of_lt hrad₁) hradlt


/--
The original Gaussian-tapered meridian family with its parameter promoted
to a function of proper time. This is a geometric deformation parameter,
not an externally imposed scale factor.
-/
noncomputable def timeDependentSurfaceHeight
    (a : ℝ → ℝ) (t u r : ℝ) : ℝ :=
  surfaceHeight (a t) u r

/-- At every time, the time-dependent meridian is exactly the original
curve evaluated at the current parameter a(t). -/
theorem timeDependentSurfaceHeight_on_meridian
    (a : ℝ → ℝ) (t u : ℝ) :
    timeDependentSurfaceHeight a t u 0 = curveProfile (a t) u := by
  exact surfaceHeight_on_meridian (a t) u

/-- Whenever a(t) increases, the original meridian height increases
strictly at each fixed admissible positive u. -/
theorem timeDependentMeridian_strictMono
    {a : ℝ → ℝ} {t₁ t₂ u : ℝ}
    (hu : 0 < u) (ha₁ : 0 < a t₁)
    (haa : a t₁ < a t₂)
    (hdom : 1 < a t₁ * u ^ 2) :
    timeDependentSurfaceHeight a t₁ u 0 <
      timeDependentSurfaceHeight a t₂ u 0 := by
  rw [timeDependentSurfaceHeight_on_meridian,
    timeDependentSurfaceHeight_on_meridian]
  exact curveProfile_strictMono_parameter hu ha₁ haa hdom


/-- Rationalization of the positive profile gap. -/
theorem profileGap_rationalized {a u : ℝ}
    (ha : 0 < a) (hu : 0 < u) (hdom : 1 < a * u ^ 2) :
    profileGap a u =
      1 / (a * u ^ 2 * (asymptoticProfile a u + curveProfile a u)) := by
  have hrad := curveProfile_radicand_pos ha hu hdom
  have hp : 0 < a * u ^ 2 := mul_pos ha (sq_pos_of_pos hu)
  have hfpos : 0 < curveProfile a u := Real.sqrt_pos.2 hrad
  have hgpos : 0 < asymptoticProfile a u :=
    mul_pos (Real.sqrt_pos.2 ha) hu
  have hsum : 0 < asymptoticProfile a u + curveProfile a u :=
    add_pos hgpos hfpos
  have hgSq : asymptoticProfile a u ^ 2 = a * u ^ 2 := by
    unfold asymptoticProfile
    rw [mul_pow, Real.sq_sqrt (le_of_lt ha)]
  have hfSq : curveProfile a u ^ 2 =
      a * u ^ 2 - 1 / (a * u ^ 2) := by
    unfold curveProfile
    exact Real.sq_sqrt (le_of_lt hrad)
  have hdiff :
      asymptoticProfile a u ^ 2 - curveProfile a u ^ 2 =
        1 / (a * u ^ 2) := by
    rw [hgSq, hfSq]
    ring
  unfold profileGap
  calc
    asymptoticProfile a u - curveProfile a u =
        (asymptoticProfile a u ^ 2 - curveProfile a u ^ 2) /
          (asymptoticProfile a u + curveProfile a u) := by
            field_simp [ne_of_gt hsum]
            <;> ring
    _ = (1 / (a * u ^ 2)) /
          (asymptoticProfile a u + curveProfile a u) := by rw [hdiff]
    _ = 1 / (a * u ^ 2 *
          (asymptoticProfile a u + curveProfile a u)) := by
            field_simp [ne_of_gt hp, ne_of_gt hsum]

/-- The gap has the inverse-cubic bound used in the global positivity estimate. -/
theorem profileGap_le_inverse_asymptoticProduct {a u : ℝ}
    (ha : 0 < a) (hu : 0 < u) (hdom : 1 < a * u ^ 2) :
    profileGap a u ≤ 1 / (a * u ^ 2 * (Real.sqrt a * u)) := by
  have hrad := curveProfile_radicand_pos ha hu hdom
  have hp : 0 < a * u ^ 2 := mul_pos ha (sq_pos_of_pos hu)
  have hgpos : 0 < Real.sqrt a * u := mul_pos (Real.sqrt_pos.2 ha) hu
  have hfpos : 0 < curveProfile a u := Real.sqrt_pos.2 hrad
  have hdenLarge :
      0 < a * u ^ 2 * (asymptoticProfile a u + curveProfile a u) :=
    mul_pos hp (add_pos (by simpa [asymptoticProfile] using hgpos) hfpos)
  have hdenSmall : 0 < a * u ^ 2 * (Real.sqrt a * u) :=
    mul_pos hp hgpos
  rw [profileGap_rationalized ha hu hdom]
  apply (div_le_div_iff₀ hdenLarge hdenSmall).2
  have hsmalllarge :
      a * u ^ 2 * (Real.sqrt a * u) ≤
        a * u ^ 2 * (asymptoticProfile a u + curveProfile a u) := by
    have hfnonneg : 0 ≤ curveProfile a u := Real.sqrt_nonneg _
    change a * u ^ 2 * (Real.sqrt a * u) ≤
      a * u ^ 2 * (Real.sqrt a * u + curveProfile a u)
    exact mul_le_mul_of_nonneg_left
      (le_add_of_nonneg_right hfnonneg) hp.le
  simpa using hsmalllarge

/-- The slope of the original profile strictly exceeds its asymptotic slope. -/
theorem slopeExcess_pos {a u : ℝ}
    (ha : 0 < a) (hu : 0 < u) (hdom : 1 < a * u ^ 2) :
    0 < slopeExcess a u := by
  have hrad := curveProfile_radicand_pos ha hu hdom
  have hfpos : 0 < curveProfile a u := Real.sqrt_pos.2 hrad
  have hsqrtpos : 0 < Real.sqrt a := Real.sqrt_pos.2 ha
  let N : ℝ := a * u + 1 / (a * u ^ 3)
  have hNpos : 0 < N := by
    dsimp [N]
    positivity
  have hcalc :
      (a * u + 1 / (a * u ^ 3)) ^ 2 -
        a * (a * u ^ 2 - 1 / (a * u ^ 2)) =
        3 / u ^ 2 + 1 / (a ^ 2 * u ^ 6) := by
    field_simp [ne_of_gt ha, ne_of_gt hu]
    <;> ring
  have hfSq : curveProfile a u ^ 2 =
      a * u ^ 2 - 1 / (a * u ^ 2) := by
    unfold curveProfile
    exact Real.sq_sqrt (le_of_lt hrad)
  have hNsq : a * curveProfile a u ^ 2 < N ^ 2 := by
    rw [hfSq]
    have hpositive : 0 < 3 / u ^ 2 + 1 / (a ^ 2 * u ^ 6) := by
      positivity
    dsimp [N]
    linarith [hcalc]
  have hquotpos : 0 < N / curveProfile a u := div_pos hNpos hfpos
  have hsq :
      (Real.sqrt a) ^ 2 < (N / curveProfile a u) ^ 2 := by
    rw [Real.sq_sqrt (le_of_lt ha), div_pow]
    apply (lt_div_iff₀ (sq_pos_of_pos hfpos)).2
    exact hNsq
  have hderiv :
      Real.sqrt a < N / curveProfile a u :=
    (sq_lt_sq₀ (le_of_lt hsqrtpos) (le_of_lt hquotpos)).1 hsq
  unfold slopeExcess profileDerivative
  change 0 < N / curveProfile a u - Real.sqrt a
  exact sub_pos.mpr hderiv


/-- The original profile has the derivative displayed in the manuscript. -/
theorem curveProfile_hasDerivAt {a u : ℝ}
    (ha : 0 < a) (hu : 0 < u) (hdom : 1 < a * u ^ 2) :
    HasDerivAt (curveProfile a) (profileDerivative a u) u := by
  have hp : 0 < a * u ^ 2 := mul_pos ha (sq_pos_of_pos hu)
  have hradpos := curveProfile_radicand_pos ha hu hdom
  have hbase : HasDerivAt (fun z : ℝ => a * z ^ 2) (2 * a * u) u := by
    convert (hasDerivAt_pow 2 u).const_mul a using 1 <;> ring
  have hinv := hbase.inv (ne_of_gt hp)
  have hrad :
      HasDerivAt (fun z : ℝ => a * z ^ 2 - 1 / (a * z ^ 2))
        (2 * a * u + 2 / (a * u ^ 3)) u := by
    convert hbase.sub hinv using 1
    · ext z
      simp [one_div]
    · field_simp [ne_of_gt ha, ne_of_gt hu]
      <;> ring
  have hsqrt := HasDerivAt.sqrt hrad (ne_of_gt hradpos)
  change HasDerivAt
    (fun z : ℝ => Real.sqrt (a * z ^ 2 - 1 / (a * z ^ 2)))
    (profileDerivative a u) u
  convert hsqrt using 1
  unfold profileDerivative curveProfile
  field_simp [ne_of_gt ha, ne_of_gt hu, ne_of_gt hradpos]
  <;> ring

/-- The gap between the asymptotic line and the original profile is differentiable. -/
theorem profileGap_hasDerivAt {a u : ℝ}
    (ha : 0 < a) (hu : 0 < u) (hdom : 1 < a * u ^ 2) :
    HasDerivAt (profileGap a) (-slopeExcess a u) u := by
  have hlinear :
      HasDerivAt (asymptoticProfile a) (Real.sqrt a) u := by
    change HasDerivAt (fun z : ℝ => Real.sqrt a * z) (Real.sqrt a) u
    convert (hasDerivAt_id u).const_mul (Real.sqrt a) using 1 <;> simp
  have hcurve := curveProfile_hasDerivAt ha hu hdom
  unfold profileGap
  convert hlinear.sub hcurve using 1
  unfold slopeExcess
  ring

/-- The Gaussian taper derivative with respect to hyperbolic radius. -/
theorem taperWeight_hasDerivAt_r (u r : ℝ) :
    HasDerivAt (taperWeight u)
      (-2 * u ^ 2 * r * taperWeight u r) r := by
  have hlinear : HasDerivAt (fun s : ℝ => u * s) u r := by
    simpa [id] using (hasDerivAt_id r).const_mul u
  have hpow : HasDerivAt (fun s : ℝ => (u * s) ^ 2)
      (2 * (u * r) * u) r := by
    convert hlinear.pow 2 using 1 <;> ring
  have hnegative : HasDerivAt (fun s : ℝ => -(u * s) ^ 2)
      (- (2 * (u * r) * u)) r := hpow.neg
  convert hnegative.exp using 1
  · rfl
  · simp [taperWeight, taperArgument]
    <;> ring

/-- The Gaussian taper derivative with respect to the meridian variable. -/
theorem taperWeight_hasDerivAt_u (u r : ℝ) :
    HasDerivAt (fun s : ℝ => taperWeight s r)
      (-2 * u * r ^ 2 * taperWeight u r) u := by
  have hlinear : HasDerivAt (fun s : ℝ => s * r) r u := by
    simpa [id] using (hasDerivAt_id u).mul_const r
  have hpow : HasDerivAt (fun s : ℝ => (s * r) ^ 2)
      (2 * (u * r) * r) u := by
    convert hlinear.pow 2 using 1 <;> ring
  have hnegative : HasDerivAt (fun s : ℝ => -(s * r) ^ 2)
      (- (2 * (u * r) * r)) u := hpow.neg
  convert hnegative.exp using 1
  · rfl
  · simp [taperWeight, taperArgument]
    <;> ring

/-- The actual partial derivative of the immersion height in the transverse direction. -/
theorem surfaceHeight_hasDerivAt_r {a u r : ℝ} :
    HasDerivAt (surfaceHeight a u) (heightR a u r) r := by
  have hconstant :
      HasDerivAt (fun s : ℝ => asymptoticProfile a u) 0 r :=
    hasDerivAt_const r _
  have hgap :
      HasDerivAt (fun s : ℝ => profileGap a u) 0 r :=
    hasDerivAt_const r _
  have hproduct := hgap.mul (taperWeight_hasDerivAt_r u r)
  have hheight := hconstant.sub hproduct
  change HasDerivAt
    (fun s : ℝ => asymptoticProfile a u - profileGap a u * taperWeight u s)
    (heightR a u r) r
  convert hheight using 1
  unfold heightR taperArgument
  ring

/-- The actual partial derivative of the immersion height in the meridian direction. -/
theorem surfaceHeight_hasDerivAt_u {a u r : ℝ}
    (ha : 0 < a) (hu : 0 < u) (hdom : 1 < a * u ^ 2) :
    HasDerivAt (fun s : ℝ => surfaceHeight a s r)
      (heightU a u r) u := by
  have hlinear :
      HasDerivAt (asymptoticProfile a) (Real.sqrt a) u := by
    change HasDerivAt (fun s : ℝ => Real.sqrt a * s) (Real.sqrt a) u
    convert (hasDerivAt_id u).const_mul (Real.sqrt a) using 1 <;> simp
  have hgap := profileGap_hasDerivAt ha hu hdom
  have hweight := taperWeight_hasDerivAt_u u r
  have hproduct := hgap.mul hweight
  have hheight := hlinear.sub hproduct
  convert hheight using 1
  · ext s
    rfl
  · unfold heightU radialIncrement slopeExcess taperArgument
    field_simp [ne_of_gt hu]
    <;> ring

/-- At zero hyperbolic radius, the proposed surface recovers the original curve. -/
theorem surfaceHeight_center (a u : ℝ) :
    surfaceHeight a u 0 = curveProfile a u := by
  unfold surfaceHeight profileGap asymptoticProfile taperWeight taperArgument
  simp [Real.exp_zero]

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



/-- The Gaussian taper is positive at every finite point. -/
theorem taperWeight_pos (u r : ℝ) : 0 < taperWeight u r := by
  unfold taperWeight
  exact Real.exp_pos _

/-- The Gaussian taper is bounded above by one. -/
theorem taperWeight_le_one (u r : ℝ) : taperWeight u r ≤ 1 := by
  unfold taperWeight
  rw [Real.exp_le_one_iff]
  exact neg_nonpos.mpr (sq_nonneg (taperArgument u r))

/-- The meridian increment in the radial derivative is strictly positive. -/
theorem radialIncrement_pos {a u r : ℝ}
    (ha : 0 < a) (hu : 0 < u) (hdom : 1 < a * u ^ 2) :
    0 < radialIncrement a u r := by
  have hk := slopeExcess_pos ha hu hdom
  have hd := profileGap_pos ha hu hdom
  have hnonneg :
      0 ≤ 2 * profileGap a u * taperArgument u r ^ 2 / u := by
    positivity
  unfold radialIncrement
  linarith

/-- The radial increment dominates its Gaussian-profile correction. -/
theorem radialIncrement_lower_bound {a u r : ℝ}
    (ha : 0 < a) (hu : 0 < u) (hdom : 1 < a * u ^ 2) :
    2 * profileGap a u * taperArgument u r ^ 2 / u
      ≤ radialIncrement a u r := by
  have hk := slopeExcess_pos ha hu hdom
  unfold radialIncrement
  linarith

/-- The tapered profile gap remains below the asymptotic meridian slope. -/
theorem profileGap_mul_taperWeight_lt_slope {a u r : ℝ}
    (ha : 1 ≤ a) (hu : 0 < u) (hdom : 1 < a * u ^ 2) :
    profileGap a u * taperWeight u r < Real.sqrt a / u := by
  have ha0 : 0 < a := by linarith
  have hsqrt : 0 < Real.sqrt a := Real.sqrt_pos.2 ha0
  have hdpos := profileGap_pos ha0 hu hdom
  have hApos := taperWeight_pos u r
  have hAle := taperWeight_le_one u r
  have hgap := profileGap_le_inverse_asymptoticProduct ha0 hu hdom
  have hden : 0 < a * u ^ 2 * (Real.sqrt a * u) :=
    mul_pos (mul_pos ha0 (sq_pos_of_pos hu)) (mul_pos hsqrt hu)
  have hpower : 1 < a ^ 2 * u ^ 2 := by
    have hmul := mul_lt_mul_of_pos_left hdom ha0
    nlinarith [ha]
  have hproduct :
      (a * u ^ 2 * (Real.sqrt a * u)) * (Real.sqrt a / u)
        = a ^ 2 * u ^ 2 := by
    field_simp [ne_of_gt hu]
    rw [Real.sq_sqrt (le_of_lt ha0)]
    <;> ring
  have hupper : 1 / (a * u ^ 2 * (Real.sqrt a * u))
      < Real.sqrt a / u := by
    apply (div_lt_iff₀ hden).2
    calc
      1 < a ^ 2 * u ^ 2 := hpower
      _ = (a * u ^ 2 * (Real.sqrt a * u)) * (Real.sqrt a / u) :=
        hproduct.symm
      _ = (Real.sqrt a / u) * (a * u ^ 2 * (Real.sqrt a * u)) := by ring
  have hmul : profileGap a u * taperWeight u r ≤ profileGap a u := by
    calc
      profileGap a u * taperWeight u r
          ≤ profileGap a u * 1 :=
            mul_le_mul_of_nonneg_left hAle hdpos.le
      _ = profileGap a u := by ring
  exact lt_of_le_of_lt hmul (lt_of_le_of_lt hgap hupper)

/-- The factorized radial Gram determinant is strictly positive on the full domain. -/
theorem radialGramDeterminantFactored_pos {a u r : ℝ}
    (ha : 1 ≤ a) (hu : 0 < u) (hdom : 1 < a * u ^ 2) :
    0 < radialGramDeterminantFactored a u r := by
  have ha0 : 0 < a := by linarith
  let A := taperWeight u r
  let d := profileGap a u
  let w := taperArgument u r
  let b := radialIncrement a u r
  have hApos : 0 < A := by
    dsimp [A]
    exact taperWeight_pos u r
  have hAone : A ≤ 1 := by
    dsimp [A]
    exact taperWeight_le_one u r
  have hdpos : 0 < d := by
    dsimp [d]
    exact profileGap_pos ha0 hu hdom
  have hkpos : 0 < slopeExcess a u := slopeExcess_pos ha0 hu hdom
  have hbpos : 0 < b := by
    dsimp [b]
    exact radialIncrement_pos ha0 hu hdom
  have hbLower : 2 * d * w ^ 2 / u ≤ b := by
    dsimp [d, w, b]
    exact radialIncrement_lower_bound ha0 hu hdom
  have hmargin : 0 < Real.sqrt a / u - d * A := by
    dsimp [d, A]
    exact sub_pos.mpr (profileGap_mul_taperWeight_lt_slope ha hu hdom)
  have hbase : 0 ≤ Real.sqrt a ^ 2 - 1 := by
    rw [Real.sq_sqrt (le_of_lt ha0)]
    linarith
  have hsquare : 0 < A ^ 2 * b ^ 2 :=
    mul_pos (sq_pos_of_pos hApos) (sq_pos_of_pos hbpos)
  have hgaussian : 0 ≤ 4 * d * A * w ^ 2 *
      (Real.sqrt a / u - d * A) := by
    positivity
  have hcorrection : 0 ≤
      2 * Real.sqrt a * A * (b - 2 * d * w ^ 2 / u) := by
    apply mul_nonneg
    · positivity
    · linarith
  have hdecomp :
      Real.sqrt a ^ 2 - 1
        + 2 * Real.sqrt a * A * b
        + A ^ 2 * (b ^ 2 - 4 * d ^ 2 * w ^ 2)
      =
      (Real.sqrt a ^ 2 - 1)
        + A ^ 2 * b ^ 2
        + 4 * d * A * w ^ 2 * (Real.sqrt a / u - d * A)
        + 2 * Real.sqrt a * A * (b - 2 * d * w ^ 2 / u) := by
    ring
  have hbracket :
      0 < Real.sqrt a ^ 2 - 1
        + 2 * Real.sqrt a * A * b
        + A ^ 2 * (b ^ 2 - 4 * d ^ 2 * w ^ 2) := by
    rw [hdecomp]
    linarith
  have hfinal :
      0 < u ^ 2 *
        (Real.sqrt a ^ 2 - 1
          + 2 * Real.sqrt a * A * b
          + A ^ 2 * (b ^ 2 - 4 * d ^ 2 * w ^ 2)) :=
    mul_pos (sq_pos_of_pos hu) hbracket
  simpa [radialGramDeterminantFactored, A, d, w, b] using hfinal

/-- The induced radial Gram determinant is positive everywhere on the open domain. -/
theorem radialGramDeterminant_pos {a u r : ℝ}
    (ha : 1 ≤ a) (hu : 0 < u) (hdom : 1 < a * u ^ 2) :
    0 < radialGramDeterminant a u r := by
  rw [radialGramDeterminant_factorization]
  exact radialGramDeterminantFactored_pos ha hu hdom



/--
The radial two-coordinate metric block is positive definite: its quadratic
form is strictly positive on every nonzero radial tangent vector.
-/
theorem radialBlockQuadraticForm_pos {a u r x y : ℝ}
    (ha : 1 ≤ a) (hu : 0 < u) (hdom : 1 < a * u ^ 2)
    (hxy : x ≠ 0 ∨ y ≠ 0) :
    0 <
      (heightU a u r ^ 2 - 1) * x ^ 2
        + 2 * heightU a u r * heightR a u r * x * y
        + (u ^ 2 + heightR a u r ^ 2) * y ^ 2 := by
  let c : ℝ := u ^ 2 + heightR a u r ^ 2
  have hc : 0 < c := by
    dsimp [c]
    positivity
  have hdet := radialGramDeterminant_pos (a := a) (u := u) (r := r) ha hu hdom
  have hcomp :
      (heightU a u r ^ 2 - 1) * x ^ 2
        + 2 * heightU a u r * heightR a u r * x * y
        + c * y ^ 2
      =
      c * (y + (heightU a u r * heightR a u r / c) * x) ^ 2
        + (radialGramDeterminant a u r / c) * x ^ 2 := by
    dsimp [c]
    unfold radialGramDeterminant
    field_simp [ne_of_gt hc]
    <;> ring
  change 0 <
    (heightU a u r ^ 2 - 1) * x ^ 2
      + 2 * heightU a u r * heightR a u r * x * y
      + c * y ^ 2
  by_cases hx : x = 0
  · have hy : y ≠ 0 := hxy.resolve_left (by simpa [hx])
    have hy2 : 0 < y ^ 2 := sq_pos_of_ne_zero hy
    rw [hcomp, hx]
    simpa using mul_pos hc hy2
  · have hx2 : 0 < x ^ 2 := sq_pos_of_ne_zero hx
    have hdetDiv : 0 < radialGramDeterminant a u r / c :=
      div_pos hdet hc
    have hsquare :
        0 ≤ c * (y + (heightU a u r * heightR a u r / c) * x) ^ 2 :=
      mul_nonneg hc.le (sq_nonneg _)
    have hpositive := mul_pos hdetDiv hx2
    rw [hcomp]
    exact add_pos_of_nonneg_of_pos hsquare hpositive

/-- The profile derivative agrees with the derivative of the original curve. -/
theorem profileDerivative_eq_curveDerivative {a u : ℝ}
    (ha : 0 < a) (hu : 0 < u) (hdom : 1 < a * u ^ 2) :
    profileDerivative a u = CosmologicalModel.Curve.curveDerivative a u := by
  have hrad := curveProfile_radicand_pos ha hu hdom
  have hsqrtpos : 0 < Real.sqrt (a * u ^ 2 - 1 / (a * u ^ 2)) :=
    Real.sqrt_pos.2 hrad
  unfold profileDerivative curveProfile CosmologicalModel.Curve.curveDerivative
    CosmologicalModel.Curve.u CosmologicalModel.Curve.radicand
  field_simp [ne_of_gt ha, ne_of_gt hu, ne_of_gt hsqrtpos]
  <;> ring

/-- At the critical parameter, the profile slope is strictly greater than one. -/
theorem profileDerivative_one_gt_one {u : ℝ} (hu : 1 < u) :
    1 < profileDerivative 1 u := by
  have hu0 : 0 < u := by linarith
  have hdom : 1 < (1 : ℝ) * u ^ 2 := by nlinarith
  have h := slopeExcess_pos (a := 1) (u := u) (by norm_num) hu0 hdom
  unfold slopeExcess at h
  rw [Real.sqrt_one] at h
  linarith

/-- The critical Gaussian profile slope excess is dominated by the original length density. -/
theorem slopeExcess_one_le_properLengthDensity {u : ℝ}
    (hu : 1 < u) :
    slopeExcess 1 u ≤
      CosmologicalModel.Length.properLengthDensity 1 u := by
  have hu0 : 0 < u := by linarith
  have hdom : 1 < (1 : ℝ) * u ^ 2 := by nlinarith
  have hp := profileDerivative_one_gt_one hu
  have heq := profileDerivative_eq_curveDerivative
    (a := 1) (u := u) (by norm_num) hu0 hdom
  have harg : 0 < profileDerivative 1 u ^ 2 - 1 := by nlinarith
  have hSigmaSq :
      CosmologicalModel.Length.properLengthDensity 1 u ^ 2 =
        profileDerivative 1 u ^ 2 - 1 := by
    unfold CosmologicalModel.Length.properLengthDensity
    rw [← heq]
    exact Real.sq_sqrt (le_of_lt harg)
  have hkpos : 0 < profileDerivative 1 u - 1 := by linarith
  have hmajor : 0 ≤ CosmologicalModel.Length.properLengthDensity 1 u :=
    Real.sqrt_nonneg _
  have hsq :
      (profileDerivative 1 u - 1) ^ 2 ≤
        CosmologicalModel.Length.properLengthDensity 1 u ^ 2 := by
    rw [hSigmaSq]
    nlinarith [hp]
  have hle :=
    (sq_le_sq₀ (le_of_lt hkpos) hmajor).1 hsq
  simpa [slopeExcess] using hle

/-- The square root of the critical slope excess is also dominated by the length density. -/
theorem sqrt_slopeExcess_one_le_properLengthDensity {u : ℝ}
    (hu : 1 < u) :
    Real.sqrt (slopeExcess 1 u) ≤
      CosmologicalModel.Length.properLengthDensity 1 u := by
  have hu0 : 0 < u := by linarith
  have hdom : 1 < (1 : ℝ) * u ^ 2 := by nlinarith
  have hp := profileDerivative_one_gt_one hu
  have heq := profileDerivative_eq_curveDerivative
    (a := 1) (u := u) (by norm_num) hu0 hdom
  have harg : 0 < profileDerivative 1 u ^ 2 - 1 := by nlinarith
  have hSigmaSq :
      CosmologicalModel.Length.properLengthDensity 1 u ^ 2 =
        profileDerivative 1 u ^ 2 - 1 := by
    unfold CosmologicalModel.Length.properLengthDensity
    rw [← heq]
    exact Real.sq_sqrt (le_of_lt harg)
  have hkpos : 0 < slopeExcess 1 u := slopeExcess_pos
    (a := 1) (u := u) (by norm_num) hu0 hdom
  have hkbound :
      slopeExcess 1 u ≤
        CosmologicalModel.Length.properLengthDensity 1 u ^ 2 := by
    unfold slopeExcess
    rw [Real.sqrt_one, hSigmaSq]
    nlinarith [hp]
  have hsq :
      Real.sqrt (slopeExcess 1 u) ^ 2 ≤
        CosmologicalModel.Length.properLengthDensity 1 u ^ 2 := by
    rw [Real.sq_sqrt (le_of_lt hkpos)]
    exact hkbound
  exact (sq_le_sq₀ (Real.sqrt_nonneg _) (Real.sqrt_nonneg _)).1 hsq

/-- The critical profile slope excess is integrable on the full open branch. -/
theorem slopeExcess_one_integrableOn :
    MeasureTheory.IntegrableOn (slopeExcess 1) (Set.Ioi 1)
      MeasureTheory.volume := by
  have hsigma :=
    CosmologicalModel.Length.properLengthDensity_one_integrableOn
  have hmeas : Measurable (slopeExcess 1) := by
    unfold slopeExcess profileDerivative curveProfile
    fun_prop
  refine hsigma.mono' hmeas.aestronglyMeasurable ?_
  filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioi] with u hu
  have hbound := slopeExcess_one_le_properLengthDensity hu
  have hu1 : 1 < u := by simpa [Set.mem_Ioi] using hu
  have hu0 : 0 < u := lt_trans (by norm_num) hu1
  have hdom : 1 < (1 : ℝ) * u ^ 2 := by nlinarith
  have hk : 0 ≤ slopeExcess 1 u := le_of_lt (slopeExcess_pos
    (a := 1) (u := u) (by norm_num) hu0 hdom)
  have hs : 0 ≤ CosmologicalModel.Length.properLengthDensity 1 u :=
    Real.sqrt_nonneg _
  simpa only [Real.norm_eq_abs, abs_of_nonneg hk, abs_of_nonneg hs] using hbound

/-- The square root of the critical profile slope excess is integrable. -/
theorem sqrt_slopeExcess_one_integrableOn :
    MeasureTheory.IntegrableOn (fun u => Real.sqrt (slopeExcess 1 u))
      (Set.Ioi 1) MeasureTheory.volume := by
  have hsigma :=
    CosmologicalModel.Length.properLengthDensity_one_integrableOn
  have hkmeas : Measurable (slopeExcess 1) := by
    unfold slopeExcess profileDerivative curveProfile
    fun_prop
  have hmeas : Measurable (fun u => Real.sqrt (slopeExcess 1 u)) :=
    Real.continuous_sqrt.measurable.comp hkmeas
  refine hsigma.mono' hmeas.aestronglyMeasurable ?_
  filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioi] with u hu
  have hbound := sqrt_slopeExcess_one_le_properLengthDensity hu
  have hk : 0 ≤ Real.sqrt (slopeExcess 1 u) := Real.sqrt_nonneg _
  have hs : 0 ≤ CosmologicalModel.Length.properLengthDensity 1 u :=
    Real.sqrt_nonneg _
  simpa only [Real.norm_eq_abs, abs_of_nonneg hk, abs_of_nonneg hs] using hbound




/--
A polynomially weighted Gaussian remains integrable on the positive half-line
after multiplication by an arbitrary linear exponential tilt.
This estimate supplies the one-variable Gaussian factors needed for the
critical higher-dimensional volume majorant.
-/
theorem weightedGaussianShift_integrableOn {m s b : ℝ}
    (hs : -1 < s) (hb : 0 < b) :
    MeasureTheory.IntegrableOn
      (fun x : ℝ => x ^ s * Real.exp (m * x - b * x ^ 2))
      (Set.Ioi 0) MeasureTheory.volume := by
  let C : ℝ := Real.exp (m ^ 2 / (2 * b))
  have hbase :
      MeasureTheory.IntegrableOn
        (fun x : ℝ => x ^ s * Real.exp (-(b / 2) * x ^ 2))
        (Set.Ioi 0) MeasureTheory.volume :=
    integrableOn_rpow_mul_exp_neg_mul_sq
      (by positivity) hs
  have hmajor :
      MeasureTheory.IntegrableOn
        (fun x : ℝ => C * (x ^ s * Real.exp (-(b / 2) * x ^ 2)))
        (Set.Ioi 0) MeasureTheory.volume := by
    exact hbase.const_mul C
  have hmeas : Measurable
      (fun x : ℝ => x ^ s * Real.exp (m * x - b * x ^ 2)) := by
    fun_prop
  refine hmajor.mono' hmeas.aestronglyMeasurable ?_
  filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioi] with x hx
  have hxpos : 0 < x := by exact hx
  have hquad₀ : m * x - (b / 2) * x ^ 2 ≤ m ^ 2 / (2 * b) := by
    apply (le_div_iff₀ (by positivity : 0 < 2 * b)).2
    nlinarith [sq_nonneg (b * x - m)]
  have hquad : m * x - b * x ^ 2 ≤
      m ^ 2 / (2 * b) - (b / 2) * x ^ 2 := by
    linarith
  have hexp : Real.exp (m * x - b * x ^ 2) ≤
      C * Real.exp (-(b / 2) * x ^ 2) := by
    calc
      Real.exp (m * x - b * x ^ 2)
          ≤ Real.exp (m ^ 2 / (2 * b) - (b / 2) * x ^ 2) :=
            Real.exp_le_exp.mpr hquad
      _ = C * Real.exp (-(b / 2) * x ^ 2) := by
        rw [← Real.exp_add]
        congr 1
        ring
  have hpow : 0 ≤ x ^ s := Real.rpow_nonneg (le_of_lt hxpos) s
  have hterm :
      x ^ s * Real.exp (m * x - b * x ^ 2)
        ≤ C * (x ^ s * Real.exp (-(b / 2) * x ^ 2)) := by
    calc
      x ^ s * Real.exp (m * x - b * x ^ 2)
          ≤ x ^ s * (C * Real.exp (-(b / 2) * x ^ 2)) :=
            mul_le_mul_of_nonneg_left hexp hpow
      _ = C * (x ^ s * Real.exp (-(b / 2) * x ^ 2)) := by ring
  have hleft : 0 ≤ x ^ s * Real.exp (m * x - b * x ^ 2) :=
    mul_nonneg hpow (Real.exp_pos _).le
  have hright : 0 ≤ C * (x ^ s * Real.exp (-(b / 2) * x ^ 2)) :=
    mul_nonneg (Real.exp_pos _).le
      (mul_nonneg hpow (Real.exp_pos _).le)
  simpa only [Real.norm_eq_abs, abs_of_nonneg hleft, abs_of_nonneg hright]
    using hterm



/--
Products of two one-variable integrable functions are integrable on the
corresponding positive quadrant. This packages the product-measure step used
to integrate the separated DOC-0007 critical-volume majorant.
-/
theorem integrableOn_mul_separable_Ioi {a b : ℝ} {f g : ℝ → ℝ}
    (hf : MeasureTheory.IntegrableOn f (Set.Ioi a) MeasureTheory.volume)
    (hg : MeasureTheory.IntegrableOn g (Set.Ioi b) MeasureTheory.volume) :
    MeasureTheory.IntegrableOn
      (fun p : ℝ × ℝ => f p.1 * g p.2)
      (Set.Ioi a ×ˢ Set.Ioi b) MeasureTheory.volume := by
  rw [MeasureTheory.IntegrableOn, MeasureTheory.Measure.volume_eq_prod ℝ ℝ,
    ← MeasureTheory.Measure.prod_restrict]
  exact hf.mul_prod hg

/-- The inverse-square meridian weight is integrable on the critical branch. -/
theorem inverseSquare_integrableOn :
    MeasureTheory.IntegrableOn (fun u : ℝ => u ^ (-2 : ℝ))
      (Set.Ioi 1) MeasureTheory.volume := by
  exact integrableOn_Ioi_rpow_of_lt (by norm_num) (by norm_num)

/-- The inverse-fourth-power meridian weight is integrable on the critical branch. -/
theorem inverseFourth_integrableOn :
    MeasureTheory.IntegrableOn (fun u : ℝ => u ^ (-4 : ℝ))
      (Set.Ioi 1) MeasureTheory.volume := by
  exact integrableOn_Ioi_rpow_of_lt (by norm_num) (by norm_num)


/-- On the nonnegative half-line, sinh is bounded by x times the exponential. -/
theorem sinh_le_mul_exp_of_nonneg {x : ℝ} (hx : 0 ≤ x) :
    Real.sinh x ≤ x * Real.exp x := by
  have hlinear : 1 - Real.exp (-2 * x) ≤ 2 * x := by
    have h := Real.add_one_le_exp (-2 * x)
    linarith
  have hmul : Real.exp x * Real.exp (-2 * x) = Real.exp (-x) := by
    rw [← Real.exp_add]
    congr 1
    ring
  have hfactor :
      Real.exp x * (1 - Real.exp (-2 * x)) =
        Real.exp x - Real.exp (-x) := by
    calc
      Real.exp x * (1 - Real.exp (-2 * x))
          = Real.exp x - Real.exp x * Real.exp (-2 * x) := by ring
      _ = Real.exp x - Real.exp (-x) := by rw [hmul]
  have hscaled :=
    mul_le_mul_of_nonneg_left hlinear (Real.exp_pos x).le
  rw [hfactor] at hscaled
  rw [Real.sinh_eq]
  nlinarith

/--
The Milne angular-radius factor is bounded by a polynomial times a linear
exponential in the transformed coordinate w = u*r.
-/
theorem milne_radiusFactor_le_gaussianMajorant {u w : ℝ}
    (hu : 1 ≤ u) (hw : 0 ≤ w) :
    u * Real.sinh (w / u) ≤ w * Real.exp w := by
  have hu0 : 0 < u := by linarith
  have hx : 0 ≤ w / u := div_nonneg hw hu0.le
  have hsin := sinh_le_mul_exp_of_nonneg hx
  have hdiv : w / u ≤ w := by
    apply (div_le_iff₀ hu0).2
    nlinarith [mul_nonneg hw (sub_nonneg.mpr hu)]
  calc
    u * Real.sinh (w / u)
        ≤ u * ((w / u) * Real.exp (w / u)) :=
          mul_le_mul_of_nonneg_left hsin hu0.le
    _ = w * Real.exp (w / u) := by
          field_simp [ne_of_gt hu0]
          <;> ring
    _ ≤ w * Real.exp w :=
          mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr hdiv) hw




/--
For every supercritical parameter a>1, the normalized radial Gram determinant
is bounded below by the constant excess a-1. The estimate is uniform in the
finite transverse coordinate r.
-/
theorem radialGramDeterminantFactored_ge_supercritical
    {a u r : ℝ} (ha : 1 < a) (hu : 0 < u)
    (hdom : 1 < a * u ^ 2) :
    u ^ 2 * (a - 1) ≤ radialGramDeterminantFactored a u r := by
  have ha0 : 0 < a := by linarith
  let A := taperWeight u r
  let d := profileGap a u
  let w := taperArgument u r
  let b := radialIncrement a u r
  have hApos : 0 < A := by
    dsimp [A]
    exact taperWeight_pos u r
  have hdpos : 0 < d := by
    dsimp [d]
    exact profileGap_pos ha0 hu hdom
  have hbpos : 0 < b := by
    dsimp [b]
    exact radialIncrement_pos ha0 hu hdom
  have hbLower : 2 * d * w ^ 2 / u ≤ b := by
    dsimp [d, w, b]
    exact radialIncrement_lower_bound ha0 hu hdom
  have hmargin : 0 < Real.sqrt a / u - d * A := by
    dsimp [d, A]
    exact sub_pos.mpr
      (profileGap_mul_taperWeight_lt_slope (le_of_lt ha) hu hdom)
  have hbase : Real.sqrt a ^ 2 - 1 = a - 1 := by
    rw [Real.sq_sqrt (le_of_lt ha0)]
  have hsquare : 0 ≤ A ^ 2 * b ^ 2 := by positivity
  have hgaussian : 0 ≤ 4 * d * A * w ^ 2 *
      (Real.sqrt a / u - d * A) := by
    positivity
  have hcorrection : 0 ≤
      2 * Real.sqrt a * A * (b - 2 * d * w ^ 2 / u) := by
    apply mul_nonneg
    · positivity
    · linarith
  have hdecomp :
      Real.sqrt a ^ 2 - 1
        + 2 * Real.sqrt a * A * b
        + A ^ 2 * (b ^ 2 - 4 * d ^ 2 * w ^ 2)
      =
      (Real.sqrt a ^ 2 - 1)
        + A ^ 2 * b ^ 2
        + 4 * d * A * w ^ 2 * (Real.sqrt a / u - d * A)
        + 2 * Real.sqrt a * A * (b - 2 * d * w ^ 2 / u) := by
    ring
  have hbracket :
      a - 1 ≤
        Real.sqrt a ^ 2 - 1
          + 2 * Real.sqrt a * A * b
          + A ^ 2 * (b ^ 2 - 4 * d ^ 2 * w ^ 2) := by
    calc
      a - 1 = Real.sqrt a ^ 2 - 1 := hbase.symm
      _ ≤ Real.sqrt a ^ 2 - 1
          + A ^ 2 * b ^ 2
          + 4 * d * A * w ^ 2 * (Real.sqrt a / u - d * A)
          + 2 * Real.sqrt a * A * (b - 2 * d * w ^ 2 / u) := by
            nlinarith [hsquare, hgaussian, hcorrection]
      _ = Real.sqrt a ^ 2 - 1
          + 2 * Real.sqrt a * A * b
          + A ^ 2 * (b ^ 2 - 4 * d ^ 2 * w ^ 2) := hdecomp.symm
  calc
    u ^ 2 * (a - 1)
        ≤ u ^ 2 *
            (Real.sqrt a ^ 2 - 1
              + 2 * Real.sqrt a * A * b
              + A ^ 2 * (b ^ 2 - 4 * d ^ 2 * w ^ 2)) :=
          mul_le_mul_of_nonneg_left hbracket (sq_nonneg u)
    _ = radialGramDeterminantFactored a u r := by
          simp [radialGramDeterminantFactored, A, d, w, b]

/-- Four separated terms controlling the critical higher-dimensional volume density. -/
noncomputable def criticalVolumeMajorant (n u w : ℝ) : ℝ :=
  Real.sqrt (slopeExcess 1 u) *
      (Real.sqrt 2 * (w ^ (n - 1) *
        Real.exp ((n - 1) * w - (1 / 2 : ℝ) * w ^ 2)))
    + u ^ (-2 : ℝ) *
      (2 * (w ^ n *
        Real.exp ((n - 1) * w - (1 / 2 : ℝ) * w ^ 2)))
    + slopeExcess 1 u *
      (w ^ (n - 1) * Real.exp ((n - 1) * w - w ^ 2))
    + u ^ (-4 : ℝ) *
      (2 * (w ^ (n + 1) * Real.exp ((n - 1) * w - w ^ 2)))

set_option maxHeartbeats 10000000 in
/--
For every real dimension parameter n ≥ 1, the four-term separated critical
volume majorant is integrable on the meridian/transverse parameter quadrant.
-/
theorem criticalVolumeMajorant_integrableOn {n : ℝ} (hn : 1 ≤ n) :
    MeasureTheory.IntegrableOn
      (fun p : ℝ × ℝ => criticalVolumeMajorant n p.1 p.2)
      (Set.Ioi 1 ×ˢ Set.Ioi 0) MeasureTheory.volume := by
  have hn0 : 0 ≤ n - 1 := by linarith
  have hs₁ : -1 < n - 1 := by linarith
  have hs₂ : -1 < n := by linarith
  have hs₄ : -1 < n + 1 := by linarith
  have hU₁ := sqrt_slopeExcess_one_integrableOn
  have hU₂ := inverseSquare_integrableOn
  have hU₃ := slopeExcess_one_integrableOn
  have hU₄ := inverseFourth_integrableOn
  have hW₁ := weightedGaussianShift_integrableOn
    (m := n - 1) (s := n - 1) (b := (1 / 2 : ℝ)) hs₁ (by norm_num)
  have hW₂ := weightedGaussianShift_integrableOn
    (m := n - 1) (s := n) (b := (1 / 2 : ℝ)) hs₂ (by norm_num)
  have hW₃ := weightedGaussianShift_integrableOn
    (m := n - 1) (s := n - 1) (b := (1 : ℝ)) hs₁ (by norm_num)
  have hW₄ := weightedGaussianShift_integrableOn
    (m := n - 1) (s := n + 1) (b := (1 : ℝ)) hs₄ (by norm_num)
  have hW₁' := hW₁.const_mul (Real.sqrt 2)
  have hW₂' := hW₂.const_mul (2 : ℝ)
  have hW₄' := hW₄.const_mul (2 : ℝ)
  have hP₁ := integrableOn_mul_separable_Ioi hU₁ hW₁'
  have hP₂ := integrableOn_mul_separable_Ioi hU₂ hW₂'
  have hP₃ := integrableOn_mul_separable_Ioi hU₃ hW₃
  have hP₄ := integrableOn_mul_separable_Ioi hU₄ hW₄'
  have hfun :
      (fun p : ℝ × ℝ => criticalVolumeMajorant n p.1 p.2) =
        (fun p : ℝ × ℝ =>
          Real.sqrt (slopeExcess 1 p.1) *
            (Real.sqrt 2 * (p.2 ^ (n - 1) *
              Real.exp ((n - 1) * p.2 - (1 / 2 : ℝ) * p.2 ^ 2)))
          + p.1 ^ (-2 : ℝ) *
            (2 * (p.2 ^ n *
              Real.exp ((n - 1) * p.2 - (1 / 2 : ℝ) * p.2 ^ 2)))
          + slopeExcess 1 p.1 *
            (p.2 ^ (n - 1) * Real.exp ((n - 1) * p.2 - p.2 ^ 2))
          + p.1 ^ (-4 : ℝ) *
            (2 * (p.2 ^ (n + 1) * Real.exp ((n - 1) * p.2 - p.2 ^ 2)))) := by
    funext p
    simp [criticalVolumeMajorant]
  rw [hfun]
  convert ((hP₁.add hP₂).add hP₃).add hP₄ using 1
  ext p
  simp [criticalVolumeMajorant] <;> ring_nf




/-- At the critical parameter, the profile gap is bounded by the inverse cube. -/
theorem profileGap_one_le_inv_cube {u : ℝ} (hu : 1 < u) :
    profileGap 1 u ≤ 1 / u ^ 3 := by
  have hu0 : 0 < u := by linarith
  have hdom : 1 < (1 : ℝ) * u ^ 2 := by nlinarith
  have h := profileGap_le_inverse_asymptoticProduct
    (a := 1) (u := u) (by norm_num) hu0 hdom
  have h' : profileGap 1 u ≤ 1 / (u ^ 2 * u) := by
    simpa [Real.sqrt_one] using h
  calc
    profileGap 1 u ≤ 1 / (u ^ 2 * u) := h'
    _ = 1 / u ^ 3 := by congr 1 <;> ring

/--
At the critical parameter, the radial increment is bounded above by the
slope excess plus the explicit inverse-fourth-power correction.
-/
theorem radialIncrement_one_upper_bound {u w : ℝ} (hu : 1 < u) :
    radialIncrement 1 u (w / u) ≤
      slopeExcess 1 u + 2 * w ^ 2 / u ^ 4 := by
  have hu0 : 0 < u := by linarith
  have hgap := profileGap_one_le_inv_cube hu
  have hquot :
      profileGap 1 u / u ≤ (1 / u ^ 3) / u :=
    div_le_div_of_nonneg_right hgap (le_of_lt hu0)
  have hquot' : profileGap 1 u / u ≤ 1 / u ^ 4 := by
    calc
      profileGap 1 u / u ≤ (1 / u ^ 3) / u := hquot
      _ = 1 / u ^ 4 := by field_simp [ne_of_gt hu0] <;> ring
  have harg : taperArgument u (w / u) = w := by
    unfold taperArgument
    field_simp [ne_of_gt hu0]
  unfold radialIncrement
  rw [harg]
  calc
    slopeExcess 1 u + 2 * profileGap 1 u * w ^ 2 / u
        = slopeExcess 1 u + (2 * w ^ 2) * (profileGap 1 u / u) := by ring
    _ ≤ slopeExcess 1 u + (2 * w ^ 2) * (1 / u ^ 4) := by
      calc
        slopeExcess 1 u + (2 * w ^ 2) * (profileGap 1 u / u)
            ≤ (2 * w ^ 2) * (profileGap 1 u / u) + slopeExcess 1 u := by
              exact le_of_eq (by ring)
        _ ≤ slopeExcess 1 u + (2 * w ^ 2) * (1 / u ^ 4) := by
          have hcoef : 0 ≤ 2 * w ^ 2 := by positivity
          have hmul := mul_le_mul_of_nonneg_left hquot' hcoef
          calc
            (2 * w ^ 2) * (profileGap 1 u / u) + slopeExcess 1 u
                = slopeExcess 1 u + (2 * w ^ 2) * (profileGap 1 u / u) := by ring
            _ ≤ slopeExcess 1 u + (2 * w ^ 2) * (1 / u ^ 4) :=
              add_le_add_right hmul (slopeExcess 1 u)
        _ = slopeExcess 1 u + (2 * w ^ 2) * (1 / u ^ 4) := by ring
    _ = slopeExcess 1 u + 2 * w ^ 2 / u ^ 4 := by ring

/-- The normalized radial Gram determinant in the critical transformed coordinates. -/
noncomputable def criticalRadialFactor (u w : ℝ) : ℝ :=
  2 * taperWeight u (w / u) * radialIncrement 1 u (w / u)
    + (taperWeight u (w / u)) ^ 2 *
        (radialIncrement 1 u (w / u) ^ 2
          - 4 * (profileGap 1 u) ^ 2 * w ^ 2)

/-- The critical radial factor is exactly the radial Gram determinant divided by u². -/
theorem criticalRadialFactor_eq_radialGramDeterminantFactored
    {u w : ℝ} (hu : 1 < u) :
    radialGramDeterminantFactored 1 u (w / u)
      = u ^ 2 * criticalRadialFactor u w := by
  have hu0 : 0 < u := by linarith
  have harg : taperArgument u (w / u) = w := by
    unfold taperArgument
    field_simp [ne_of_gt hu0]
  unfold radialGramDeterminantFactored criticalRadialFactor
  rw [Real.sqrt_one, harg]
  ring

/-- The normalized critical radial Gram determinant is strictly positive. -/
theorem criticalRadialFactor_pos {u w : ℝ} (hu : 1 < u) :
    0 < criticalRadialFactor u w := by
  have hu0 : 0 < u := by linarith
  have hdom : 1 < (1 : ℝ) * u ^ 2 := by nlinarith
  have hdet := radialGramDeterminantFactored_pos
    (a := 1) (u := u) (r := w / u) (by norm_num) hu0 hdom
  rw [criticalRadialFactor_eq_radialGramDeterminantFactored hu] at hdet
  have huSq : 0 < u ^ 2 := sq_pos_of_pos hu0
  exact (mul_pos_iff_of_pos_left huSq).mp hdet

/-- The critical radial factor admits a simple quadratic upper bound. -/
theorem criticalRadialFactor_le_quadraticUpper {u w : ℝ} (hu : 1 < u) :
    criticalRadialFactor u w
      ≤ 2 * taperWeight u (w / u) * radialIncrement 1 u (w / u)
        + (taperWeight u (w / u)) ^ 2 * radialIncrement 1 u (w / u) ^ 2 := by
  have hsq := sq_nonneg
    (2 * taperWeight u (w / u) * profileGap 1 u * w)
  unfold criticalRadialFactor
  nlinarith [hsq]

/--
The square root of the critical radial factor is bounded by the square-root
term plus the linear Gaussian-profile term.
-/
theorem sqrt_criticalRadialFactor_le_basic {u w : ℝ} (hu : 1 < u) :
    Real.sqrt (criticalRadialFactor u w)
      ≤ Real.sqrt (2 * taperWeight u (w / u) * radialIncrement 1 u (w / u))
        + taperWeight u (w / u) * radialIncrement 1 u (w / u) := by
  have hu0 : 0 < u := by linarith
  have hdom : 1 < (1 : ℝ) * u ^ 2 := by nlinarith
  have hA : 0 < taperWeight u (w / u) := taperWeight_pos u (w / u)
  have hb : 0 < radialIncrement 1 u (w / u) :=
    radialIncrement_pos (a := 1) (u := u) (r := w / u)
      (by norm_num) hu0 hdom
  have hAB :
      0 < 2 * taperWeight u (w / u) * radialIncrement 1 u (w / u) := by
    positivity
  have hsum :
      0 ≤ Real.sqrt
          (2 * taperWeight u (w / u) * radialIncrement 1 u (w / u))
        + taperWeight u (w / u) * radialIncrement 1 u (w / u) := by
    positivity
  have hupper := criticalRadialFactor_le_quadraticUpper (u := u) (w := w) hu
  have hsquare :
      Real.sqrt
          (2 * taperWeight u (w / u) * radialIncrement 1 u (w / u)) ^ 2
        = 2 * taperWeight u (w / u) * radialIncrement 1 u (w / u) :=
    Real.sq_sqrt (le_of_lt hAB)
  have hcross :
      0 ≤ 2 * Real.sqrt
          (2 * taperWeight u (w / u) * radialIncrement 1 u (w / u))
        * (taperWeight u (w / u) * radialIncrement 1 u (w / u)) := by
    positivity
  rw [Real.sqrt_le_iff]
  exact ⟨hsum, by nlinarith [hupper, hsquare, hcross]⟩



/-- A one-dimensional majorant for the square root of the critical radial factor. -/
noncomputable def criticalRadialRootMajorant (u w : ℝ) : ℝ :=
  Real.exp (-(w ^ 2) / 2) *
      (Real.sqrt (2 * slopeExcess 1 u) + 2 * w / u ^ 2)
    + Real.exp (-(w ^ 2)) *
      (slopeExcess 1 u + 2 * w ^ 2 / u ^ 4)

/--
The critical radial square root is bounded by the sum of its two Gaussian
meridian contributions, uniformly for u>1 and w≥0.
-/
theorem sqrt_criticalRadialFactor_le_rootMajorant {u w : ℝ}
    (hu : 1 < u) (hw : 0 ≤ w) :
    Real.sqrt (criticalRadialFactor u w)
      ≤ criticalRadialRootMajorant u w := by
  have hu0 : 0 < u := by linarith
  have hdom : 1 < (1 : ℝ) * u ^ 2 := by nlinarith
  let A := taperWeight u (w / u)
  let b := radialIncrement 1 u (w / u)
  let k := slopeExcess 1 u
  let G := Real.exp (-(w ^ 2) / 2)
  let S := Real.sqrt (2 * k) + 2 * w / u ^ 2
  have harg : taperArgument u (w / u) = w := by
    unfold taperArgument
    field_simp [ne_of_gt hu0]
  have hApos : 0 < A := by
    dsimp [A]
    exact taperWeight_pos u (w / u)
  have hbpos : 0 < b := by
    dsimp [b]
    exact radialIncrement_pos (a := 1) (u := u) (r := w / u)
      (by norm_num) hu0 hdom
  have hkpos : 0 < k := by
    dsimp [k]
    exact slopeExcess_pos (a := 1) (u := u) (by norm_num) hu0 hdom
  have hAexp : A = Real.exp (-(w ^ 2)) := by
    dsimp [A, taperWeight]
    rw [harg]
  have hGsq : G ^ 2 = A := by
    dsimp [G]
    have hExpSq :
        Real.exp (-(w ^ 2) / 2) ^ 2 = Real.exp (-(w ^ 2)) := by
      rw [pow_two, ← Real.exp_add]
      congr 1
      ring
    exact hExpSq.trans hAexp.symm
  have hbUpper :
      b ≤ k + 2 * w ^ 2 / u ^ 4 := by
    dsimp [b, k]
    exact radialIncrement_one_upper_bound hu
  have hSsquare :
      2 * b ≤ S ^ 2 := by
    have hsqrt :
        Real.sqrt (2 * k) ^ 2 = 2 * k :=
      Real.sq_sqrt (le_of_lt (mul_pos (by norm_num) hkpos))
    have hcross : 0 ≤
        2 * Real.sqrt (2 * k) * (2 * w / u ^ 2) := by
      positivity
    have hlast : (2 * w / u ^ 2) ^ 2 = 4 * w ^ 2 / u ^ 4 := by
      field_simp [ne_of_gt hu0]
      <;> ring
    have hbUpper2 :
        2 * b ≤ 2 * k + 4 * w ^ 2 / u ^ 4 := by
      calc
        2 * b ≤ 2 * (k + 2 * w ^ 2 / u ^ 4) :=
          mul_le_mul_of_nonneg_left hbUpper (by norm_num)
        _ = 2 * k + 4 * w ^ 2 / u ^ 4 := by ring
    calc
      2 * b ≤ 2 * k + 4 * w ^ 2 / u ^ 4 := hbUpper2
      _ = Real.sqrt (2 * k) ^ 2 + (2 * w / u ^ 2) ^ 2 := by
        rw [hsqrt, hlast]
      _ ≤ Real.sqrt (2 * k) ^ 2
          + 2 * Real.sqrt (2 * k) * (2 * w / u ^ 2)
          + (2 * w / u ^ 2) ^ 2 := by
        linarith [hcross]
      _ = S ^ 2 := by
        dsimp [S]
        ring
  have htwo :
      2 * A * b ≤ (G * S) ^ 2 := by
    calc
      2 * A * b = A * (2 * b) := by ring
      _ ≤ A * S ^ 2 :=
        mul_le_mul_of_nonneg_left hSsquare (le_of_lt hApos)
      _ = (G * S) ^ 2 := by
        rw [mul_pow, hGsq]
  have hGS : 0 ≤ G * S := by
    dsimp [G, S]
    positivity
  have hroot :
      Real.sqrt (2 * A * b) ≤ G * S :=
    Real.sqrt_le_iff.mpr ⟨hGS, htwo⟩
  have hab :
      A * b ≤ Real.exp (-(w ^ 2)) *
        (k + 2 * w ^ 2 / u ^ 4) := by
    calc
      A * b ≤ A * (k + 2 * w ^ 2 / u ^ 4) :=
        mul_le_mul_of_nonneg_left hbUpper (le_of_lt hApos)
      _ = Real.exp (-(w ^ 2)) *
          (k + 2 * w ^ 2 / u ^ 4) := by rw [hAexp]
  have hbasic := sqrt_criticalRadialFactor_le_basic (u := u) (w := w) hu
  calc
    Real.sqrt (criticalRadialFactor u w)
        ≤ Real.sqrt (2 * A * b) + A * b := by
          simpa [A, b] using hbasic
    _ ≤ G * S + Real.exp (-(w ^ 2)) *
          (k + 2 * w ^ 2 / u ^ 4) :=
        add_le_add hroot hab
    _ = criticalRadialRootMajorant u w := by
          simp [criticalRadialRootMajorant, A, b, k, G, S]



/--
The Milne angular-radius estimate remains valid after raising both sides to
the nonnegative real dimension exponent n-1.
-/
theorem milne_radiusFactor_rpow_le {n u w : ℝ}
    (hn : 1 ≤ n) (hu : 1 ≤ u) (hw : 0 ≤ w) :
    (u * Real.sinh (w / u)) ^ (n - 1)
      ≤ w ^ (n - 1) * Real.exp ((n - 1) * w) := by
  have hu0 : 0 < u := by linarith
  have hsin : 0 ≤ Real.sinh (w / u) :=
    Real.sinh_nonneg_iff.mpr (div_nonneg hw hu0.le)
  have hleft : 0 ≤ u * Real.sinh (w / u) :=
    mul_nonneg (by linarith) hsin
  have hexp : 0 ≤ Real.exp w := (Real.exp_pos w).le
  have hdim : 0 ≤ n - 1 := by linarith
  have hbase := milne_radiusFactor_le_gaussianMajorant hu hw
  calc
    (u * Real.sinh (w / u)) ^ (n - 1)
        ≤ (w * Real.exp w) ^ (n - 1) :=
          Real.rpow_le_rpow hleft hbase hdim
    _ = w ^ (n - 1) * Real.exp ((n - 1) * w) := by
          rw [Real.mul_rpow hw hexp, ← Real.exp_mul]
          congr 1
          ring_nf




/-- The two-term critical radial Gaussian majorant is nonnegative. -/
theorem criticalRadialRootMajorant_nonneg {u w : ℝ}
    (hu : 1 < u) (hw : 0 ≤ w) :
    0 ≤ criticalRadialRootMajorant u w := by
  have hu0 : 0 < u := by linarith
  have hdom : 1 < (1 : ℝ) * u ^ 2 := by nlinarith
  have hk : 0 < slopeExcess 1 u :=
    slopeExcess_pos (a := 1) (u := u) (by norm_num) hu0 hdom
  unfold criticalRadialRootMajorant
  positivity



/-- The transformed critical induced-volume density in coordinates (u,w). -/
noncomputable def criticalTransformedVolumeDensity (n u w : ℝ) : ℝ :=
  Real.sqrt (criticalRadialFactor u w) *
    (u * Real.sinh (w / u)) ^ (n - 1)

/-- The untransformed critical hypersurface-volume density in coordinates (u,r). -/
noncomputable def criticalOriginalVolumeDensity (n u r : ℝ) : ℝ :=
  Real.sqrt (radialGramDeterminant 1 u r) *
    (u * Real.sinh r) ^ (n - 1)

/--
Under w = u*r, the original radial volume density is u times the transformed
density. The factor u is exactly cancelled by dr = dw/u in the coordinate
change; this identity records the Jacobian cancellation explicitly.
-/
theorem criticalOriginalVolumeDensity_transformed
    {n u w : ℝ} (hu : 1 < u) :
    criticalOriginalVolumeDensity n u (w / u)
      = u * criticalTransformedVolumeDensity n u w := by
  have hu0 : 0 < u := by linarith
  have hdet :
      radialGramDeterminant 1 u (w / u)
        = u ^ 2 * criticalRadialFactor u w := by
    rw [radialGramDeterminant_factorization]
    exact criticalRadialFactor_eq_radialGramDeterminantFactored hu
  unfold criticalOriginalVolumeDensity criticalTransformedVolumeDensity
  rw [hdet]
  have hroot :
      Real.sqrt (u ^ 2 * criticalRadialFactor u w)
        = u * Real.sqrt (criticalRadialFactor u w) := by
    rw [Real.sqrt_mul (sq_nonneg u), Real.sqrt_sq_eq_abs, abs_of_pos hu0]
  rw [hroot]
  ring

/--
For each fixed meridian parameter u>1, the original and transformed radial
volume integrals agree under the scaling substitution w = u*r.
This is the one-dimensional measure-theoretic change-of-variables step.
-/
theorem criticalOriginalRadialSliceIntegral_eq
    {n u : ℝ} (hu : 1 < u) :
    (∫ r in Set.Ioi 0, criticalOriginalVolumeDensity n u r) =
      ∫ w in Set.Ioi 0, criticalTransformedVolumeDensity n u w := by
  have hu0 : 0 < u := by linarith
  calc
    (∫ r in Set.Ioi 0, criticalOriginalVolumeDensity n u r) =
        ∫ r in Set.Ioi 0,
          u * criticalTransformedVolumeDensity n u (u * r) := by
      apply MeasureTheory.setIntegral_congr_fun measurableSet_Ioi
      intro r hr
      have h := criticalOriginalVolumeDensity_transformed
        (n := n) (u := u) (w := u * r) hu
      have hru : (u * r) / u = r := by
        field_simp [hu0.ne']
      simpa [hru] using h
    _ = u * ∫ r in Set.Ioi 0,
          criticalTransformedVolumeDensity n u (u * r) := by
      rw [MeasureTheory.integral_const_mul]
    _ = ∫ w in Set.Ioi 0, criticalTransformedVolumeDensity n u w := by
      simpa [smul_eq_mul] using
        (MeasureTheory.integral_comp_mul_left_Ioi'
          (fun w : ℝ => criticalTransformedVolumeDensity n u w) 0 hu0)

/--
The exact transformed critical density is bounded by the separated Gaussian
majorant for every real dimension n≥1, u>1 and w≥0.
-/
theorem criticalTransformedVolumeDensity_le_majorant
    {n u w : ℝ} (hn : 1 ≤ n) (hu : 1 < u) (hw : 0 ≤ w) :
    criticalTransformedVolumeDensity n u w
      ≤ criticalVolumeMajorant n u w := by
  have hu0 : 0 < u := by linarith
  have hroot := sqrt_criticalRadialFactor_le_rootMajorant hu hw
  have hang := milne_radiusFactor_rpow_le
    (n := n) (u := u) (w := w) hn (by linarith) hw
  have hsin : 0 ≤ Real.sinh (w / u) :=
    Real.sinh_nonneg_iff.mpr (div_nonneg hw hu0.le)
  have hrad : 0 ≤ u * Real.sinh (w / u) :=
    mul_nonneg (by linarith) hsin
  have hangle : 0 ≤ (u * Real.sinh (w / u)) ^ (n - 1) :=
    Real.rpow_nonneg hrad _
  have hmajorant : 0 ≤ criticalRadialRootMajorant u w :=
    criticalRadialRootMajorant_nonneg hu hw
  have hu2 : u ^ (-2 : ℝ) = 1 / u ^ 2 := by
    calc
      u ^ (-2 : ℝ) = (u ^ (2 : ℝ))⁻¹ :=
        Real.rpow_neg (le_of_lt hu0) _
      _ = (u ^ 2)⁻¹ := by rw [Real.rpow_two]
      _ = 1 / u ^ 2 := by ring
  have hu4 : u ^ (-4 : ℝ) = 1 / u ^ 4 := by
    calc
      u ^ (-4 : ℝ) = (u ^ (4 : ℝ))⁻¹ :=
        Real.rpow_neg (le_of_lt hu0) _
      _ = (u ^ 4)⁻¹ :=
        congrArg (fun z : ℝ => z⁻¹) (Real.rpow_natCast u 4)
      _ = 1 / u ^ 4 := by ring
  have hwPower1 : w * w ^ (n - 1) = w ^ n := by
    calc
      w * w ^ (n - 1) = w ^ (1 : ℝ) * w ^ (n - 1) := by rw [Real.rpow_one]
      _ = w ^ ((1 : ℝ) + (n - 1)) :=
        (Real.rpow_add' hw (by linarith : (1 : ℝ) + (n - 1) ≠ 0)).symm
      _ = w ^ n := by congr 1 <;> ring
  have hwPower2 : w ^ 2 * w ^ (n - 1) = w ^ (n + 1) := by
    calc
      w ^ 2 * w ^ (n - 1) = w ^ (2 : ℝ) * w ^ (n - 1) := by
        exact congrArg (fun z : ℝ => z * w ^ (n - 1))
          (Real.rpow_natCast w 2).symm
      _ = w ^ ((2 : ℝ) + (n - 1)) :=
        (Real.rpow_add' hw (by linarith : (2 : ℝ) + (n - 1) ≠ 0)).symm
      _ = w ^ (n + 1) := by congr 1 <;> ring
  have hExp1 :
      Real.exp (-(w ^ 2) / 2) * Real.exp ((n - 1) * w)
        = Real.exp ((n - 1) * w - (w ^ 2) / 2) := by
    rw [← Real.exp_add]
    congr 1
    ring
  have hExp2 :
      Real.exp (-(w ^ 2)) * Real.exp ((n - 1) * w)
        = Real.exp ((n - 1) * w - w ^ 2) := by
    rw [← Real.exp_add]
    congr 1
    ring
  calc
    criticalTransformedVolumeDensity n u w
        = Real.sqrt (criticalRadialFactor u w)
            * (u * Real.sinh (w / u)) ^ (n - 1) := rfl
    _ ≤ criticalRadialRootMajorant u w
          * (u * Real.sinh (w / u)) ^ (n - 1) :=
      mul_le_mul_of_nonneg_right hroot hangle
    _ ≤ criticalRadialRootMajorant u w
          * (w ^ (n - 1) * Real.exp ((n - 1) * w)) :=
      mul_le_mul_of_nonneg_left hang hmajorant
    _ = criticalVolumeMajorant n u w := by
      unfold criticalRadialRootMajorant
      rw [Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 2)]
      calc
        (Real.exp (-(w ^ 2) / 2) *
            (Real.sqrt 2 * Real.sqrt (slopeExcess 1 u) + 2 * w / u ^ 2)
          + Real.exp (-(w ^ 2)) *
            (slopeExcess 1 u + 2 * w ^ 2 / u ^ 4))
            * (w ^ (n - 1) * Real.exp ((n - 1) * w))
          =
          Real.sqrt (slopeExcess 1 u) *
              (Real.sqrt 2 * (w ^ (n - 1) *
                (Real.exp (-(w ^ 2) / 2) * Real.exp ((n - 1) * w))))
            + (1 / u ^ 2) *
              (2 * (w * w ^ (n - 1) *
                (Real.exp (-(w ^ 2) / 2) * Real.exp ((n - 1) * w))))
            + slopeExcess 1 u *
              (w ^ (n - 1) *
                (Real.exp (-(w ^ 2)) * Real.exp ((n - 1) * w)))
            + (1 / u ^ 4) *
              (2 * (w ^ 2 * w ^ (n - 1) *
                (Real.exp (-(w ^ 2)) * Real.exp ((n - 1) * w)))) := by
                ring
        _ = Real.sqrt (slopeExcess 1 u) *
              (Real.sqrt 2 * (w ^ (n - 1) *
                Real.exp ((n - 1) * w - (w ^ 2) / 2)))
            + (1 / u ^ 2) *
              (2 * (w ^ n *
                Real.exp ((n - 1) * w - (w ^ 2) / 2)))
            + slopeExcess 1 u *
              (w ^ (n - 1) * Real.exp ((n - 1) * w - w ^ 2))
            + (1 / u ^ 4) *
              (2 * (w ^ (n + 1) * Real.exp ((n - 1) * w - w ^ 2))) := by
                rw [hExp1, hExp2, hwPower1, hwPower2]
        _ = criticalVolumeMajorant n u w := by
              unfold criticalVolumeMajorant
              rw [← hu2, ← hu4]
              have hExpHalf :
                  Real.exp ((n - 1) * w - (w ^ 2) / 2)
                    = Real.exp ((n - 1) * w - (1 / 2 : ℝ) * w ^ 2) := by
                congr 1
                ring
              rw [hExpHalf]


/-- The critical transformed volume density is nonnegative on the open quadrant. -/
theorem criticalTransformedVolumeDensity_nonneg
    {n u w : ℝ} (hu : 1 < u) (hw : 0 ≤ w) :
    0 ≤ criticalTransformedVolumeDensity n u w := by
  have hu0 : 0 < u := by linarith
  have hradial : 0 < criticalRadialFactor u w :=
    criticalRadialFactor_pos hu
  have hsinh : 0 ≤ Real.sinh (w / u) :=
    Real.sinh_nonneg_iff.mpr (div_nonneg hw hu0.le)
  have hbase : 0 ≤ u * Real.sinh (w / u) :=
    mul_nonneg (le_of_lt hu0) hsinh
  unfold criticalTransformedVolumeDensity
  exact mul_nonneg (Real.sqrt_nonneg _)
    (Real.rpow_nonneg hbase _)

/-- The four-term critical Gaussian majorant is nonnegative on the open quadrant. -/
theorem criticalVolumeMajorant_nonneg
    {n u w : ℝ} (hn : 1 ≤ n) (hu : 1 < u) (hw : 0 ≤ w) :
    0 ≤ criticalVolumeMajorant n u w := by
  have hu0 : 0 < u := by linarith
  have hdom : 1 < (1 : ℝ) * u ^ 2 := by nlinarith
  have hk : 0 < slopeExcess 1 u :=
    slopeExcess_pos (a := 1) (u := u) (by norm_num) hu0 hdom
  unfold criticalVolumeMajorant
  positivity

/--
The exact transformed critical induced-volume density is integrable over
the full meridian/transverse quadrant for every finite section dimension
parameter n ≥ 1.
-/
theorem criticalTransformedVolumeDensity_integrableOn
    {n : ℝ} (hn : 1 ≤ n) :
    MeasureTheory.IntegrableOn
      (fun p : ℝ × ℝ => criticalTransformedVolumeDensity n p.1 p.2)
      (Set.Ioi 1 ×ˢ Set.Ioi 0) MeasureTheory.volume := by
  have hmajorant := criticalVolumeMajorant_integrableOn hn
  have hgap : Measurable (fun u : ℝ => profileGap 1 u) := by
    unfold profileGap asymptoticProfile curveProfile
    fun_prop
  have hslope : Measurable (fun u : ℝ => slopeExcess 1 u) := by
    unfold slopeExcess profileDerivative curveProfile
    fun_prop
  have harg :
      Measurable (fun p : ℝ × ℝ => taperArgument p.1 (p.2 / p.1)) := by
    unfold taperArgument
    fun_prop
  have hweight :
      Measurable (fun p : ℝ × ℝ => taperWeight p.1 (p.2 / p.1)) := by
    unfold taperWeight
    fun_prop
  have hgap' :
      Measurable (fun p : ℝ × ℝ => profileGap 1 p.1) :=
    hgap.comp measurable_fst
  have hslope' :
      Measurable (fun p : ℝ × ℝ => slopeExcess 1 p.1) :=
    hslope.comp measurable_fst
  have hincrement :
      Measurable (fun p : ℝ × ℝ => radialIncrement 1 p.1 (p.2 / p.1)) := by
    unfold radialIncrement
    fun_prop
  have hfactor :
      Measurable (fun p : ℝ × ℝ => criticalRadialFactor p.1 p.2) := by
    unfold criticalRadialFactor
    fun_prop
  have hmeas :
      Measurable
        (fun p : ℝ × ℝ => criticalTransformedVolumeDensity n p.1 p.2) := by
    unfold criticalTransformedVolumeDensity
    fun_prop
  refine hmajorant.mono' hmeas.aestronglyMeasurable ?_
  filter_upwards
    [MeasureTheory.ae_restrict_mem
      (measurableSet_Ioi.prod measurableSet_Ioi)] with p hp
  have hu : 1 < p.1 := hp.1
  have hw : 0 < p.2 := hp.2
  have hbound :=
    criticalTransformedVolumeDensity_le_majorant hn hu (le_of_lt hw)
  have hden :
      0 ≤ criticalTransformedVolumeDensity n p.1 p.2 :=
    criticalTransformedVolumeDensity_nonneg hu (le_of_lt hw)
  have hmaj :
      0 ≤ criticalVolumeMajorant n p.1 p.2 :=
    criticalVolumeMajorant_nonneg hn hu (le_of_lt hw)
  simpa only [Real.norm_eq_abs, abs_of_nonneg hden, abs_of_nonneg hmaj]
    using hbound


/-- The transformed critical density is strictly positive in the open quadrant. -/
theorem criticalTransformedVolumeDensity_pos
    {n u w : ℝ} (hn : 1 ≤ n) (hu : 1 < u) (hw : 0 < w) :
    0 < criticalTransformedVolumeDensity n u w := by
  have hu0 : 0 < u := by linarith
  have hradial : 0 < criticalRadialFactor u w :=
    criticalRadialFactor_pos hu
  have hsinh : 0 < Real.sinh (w / u) :=
    Real.sinh_pos_iff.mpr (div_pos hw hu0)
  have hbase : 0 < u * Real.sinh (w / u) :=
    mul_pos hu0 hsinh
  unfold criticalTransformedVolumeDensity
  exact mul_pos (Real.sqrt_pos.2 hradial)
    (Real.rpow_pos_of_pos hbase (n - 1))

/-- The critical total volume expressed in transformed coordinates (u,w). -/
noncomputable def criticalTransformedTotalVolume (n : ℝ) : ℝ :=
  ∫ p in Set.Ioi 1 ×ˢ Set.Ioi 0,
    criticalTransformedVolumeDensity n p.1 p.2

/--
The critical transformed-coordinate total volume is strictly positive for
every real section-dimension parameter n ≥ 1.
-/
theorem criticalTransformedTotalVolume_pos {n : ℝ} (hn : 1 ≤ n) :
    0 < criticalTransformedTotalVolume n := by
  let s : Set (ℝ × ℝ) := Set.Ioi 1 ×ˢ Set.Ioi 0
  let f : ℝ × ℝ → ℝ :=
    fun p => criticalTransformedVolumeDensity n p.1 p.2
  have hfi : MeasureTheory.IntegrableOn f s MeasureTheory.volume := by
    simpa [f, s] using criticalTransformedVolumeDensity_integrableOn hn
  have hnonneg : 0 ≤ᵐ[MeasureTheory.volume.restrict s] f := by
    filter_upwards
      [MeasureTheory.ae_restrict_mem
        (measurableSet_Ioi.prod measurableSet_Ioi)] with p hp
    change p.1 ∈ Set.Ioi 1 ∧ p.2 ∈ Set.Ioi 0 at hp
    rcases hp with ⟨hu, hw⟩
    exact criticalTransformedVolumeDensity_nonneg
      (by exact hu) (le_of_lt hw)
  have hsubset : s ⊆ Function.support f := by
    intro p hp
    change p.1 ∈ Set.Ioi 1 ∧ p.2 ∈ Set.Ioi 0 at hp
    rcases hp with ⟨hu, hw⟩
    rw [Function.mem_support]
    exact (criticalTransformedVolumeDensity_pos hn hu hw).ne'
  have hsmeasure : 0 < MeasureTheory.volume (Function.support f ∩ s) := by
    have hopen : IsOpen s := isOpen_Ioi.prod isOpen_Ioi
    have hpoint : ((2 : ℝ), (1 : ℝ)) ∈ s := by
      norm_num [s]
    have hsne : s.Nonempty := ⟨(2, 1), hpoint⟩
    have hpositive : 0 < MeasureTheory.volume s :=
      hopen.measure_pos MeasureTheory.volume hsne
    exact lt_of_lt_of_le hpositive
      (MeasureTheory.measure_mono (by
        intro p hp
        exact ⟨hsubset hp, hp⟩))
  have hIntegral :
      0 < ∫ p in s, f p ∂MeasureTheory.volume :=
    (MeasureTheory.setIntegral_pos_iff_support_of_nonneg_ae
      hnonneg hfi).2 hsmeasure
  simpa [criticalTransformedTotalVolume, f, s] using hIntegral



/-- The original-coordinate critical volume density is nonnegative on the
open meridian/transverse quadrant. -/
theorem criticalOriginalVolumeDensity_nonneg
    {n u r : ℝ} (hu : 1 < u) (hr : 0 < r) :
    0 ≤ criticalOriginalVolumeDensity n u r := by
  have hu0 : 0 < u := by linarith
  have h := criticalOriginalVolumeDensity_transformed
    (n := n) (u := u) (w := u * r) hu
  have hdiv : (u * r) / u = r := by
    field_simp [ne_of_gt hu0]
  rw [hdiv] at h
  rw [h]
  exact mul_nonneg hu0.le
    (criticalTransformedVolumeDensity_nonneg hu
      (le_of_lt (mul_pos hu0 hr)))

/-- The original-coordinate critical induced-volume density is integrable
on the full open quadrant for every real section-dimension parameter n≥1.
This transfers the transformed density estimate through the radial scaling
w = u*r, using the already verified slice substitution and Fubini. -/
theorem criticalOriginalVolumeDensity_integrableOn
    {n : ℝ} (hn : 1 ≤ n) :
    MeasureTheory.IntegrableOn
      (fun p : ℝ × ℝ => criticalOriginalVolumeDensity n p.1 p.2)
      (Set.Ioi 1 ×ˢ Set.Ioi 0) MeasureTheory.volume := by
  let μ : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi 1)
  let ν : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi 0)
  let s : Set (ℝ × ℝ) := Set.Ioi 1 ×ˢ Set.Ioi 0
  let fO : ℝ × ℝ → ℝ :=
    fun p => criticalOriginalVolumeDensity n p.1 p.2
  let fT : ℝ × ℝ → ℝ :=
    fun p => criticalTransformedVolumeDensity n p.1 p.2
  have hTOn : MeasureTheory.IntegrableOn fT s MeasureTheory.volume := by
    simpa [fT, s] using criticalTransformedVolumeDensity_integrableOn hn
  have hT : MeasureTheory.Integrable fT (μ.prod ν) := by
    rw [MeasureTheory.IntegrableOn, MeasureTheory.Measure.volume_eq_prod,
      ← MeasureTheory.Measure.prod_restrict] at hTOn
    simpa [μ, ν, s] using hTOn
  have hSlices : ∀ᵐ u ∂μ,
      MeasureTheory.Integrable (fun r : ℝ => fO (u, r)) ν := by
    filter_upwards
      [hT.prod_right_ae,
        MeasureTheory.ae_restrict_mem measurableSet_Ioi] with u huT hu
    change 1 < u at hu
    have hu0 : 0 < u := by linarith
    have hScaledOn :
        MeasureTheory.IntegrableOn
          (fun r : ℝ => fT (u, u * r)) (Set.Ioi 0)
          MeasureTheory.volume := by
      apply (MeasureTheory.integrableOn_Ioi_comp_mul_left_iff
        (fun w : ℝ => fT (u, w)) 0 hu0).2
      simpa [MeasureTheory.IntegrableOn, ν] using huT
    have hScaled :
        MeasureTheory.Integrable (fun r : ℝ => fT (u, u * r)) ν := by
      simpa [MeasureTheory.IntegrableOn, ν] using hScaledOn
    have hPoint :
        (fun r : ℝ => fO (u, r)) =ᵐ[ν]
          fun r => u * fT (u, u * r) := by
      filter_upwards
        [MeasureTheory.ae_restrict_mem measurableSet_Ioi] with r hr
      change 0 < r at hr
      have h := criticalOriginalVolumeDensity_transformed
        (n := n) (u := u) (w := u * r) hu
      have hdiv : (u * r) / u = r := by
        field_simp [ne_of_gt hu0]
      simpa [fO, fT, hdiv] using h
    exact (hScaled.const_mul u).congr hPoint.symm
  have hOuterEq :
      (fun u : ℝ => ∫ r, ‖fO (u, r)‖ ∂ν) =ᵐ[μ]
        fun u => ∫ w, fT (u, w) ∂ν := by
    filter_upwards
      [MeasureTheory.ae_restrict_mem measurableSet_Ioi] with u hu
    change 1 < u at hu
    have hNorm :
        (fun r : ℝ => ‖fO (u, r)‖) =ᵐ[ν]
          fun r => fO (u, r) := by
      filter_upwards
        [MeasureTheory.ae_restrict_mem measurableSet_Ioi] with r hr
      change 0 < r at hr
      rw [Real.norm_eq_abs,
        abs_of_nonneg (criticalOriginalVolumeDensity_nonneg hu hr)]
    calc
      (∫ r, ‖fO (u, r)‖ ∂ν) = ∫ r, fO (u, r) ∂ν :=
        MeasureTheory.integral_congr_ae hNorm
      _ = ∫ w, fT (u, w) ∂ν := by
        simpa [fO, fT, ν] using
          (criticalOriginalRadialSliceIntegral_eq (n := n) (u := u) hu)
  have hOuter :
      MeasureTheory.Integrable
        (fun u : ℝ => ∫ r, ‖fO (u, r)‖ ∂ν) μ :=
    (hT.integral_prod_left).congr hOuterEq.symm
  have hOmeas : MeasureTheory.AEStronglyMeasurable fO (μ.prod ν) := by
    have hm : Measurable fO := by
      dsimp [fO]
      unfold criticalOriginalVolumeDensity radialGramDeterminant
        heightU heightR radialIncrement taperWeight taperArgument
        slopeExcess profileDerivative profileGap asymptoticProfile curveProfile
      fun_prop
    exact hm.aestronglyMeasurable
  have hO : MeasureTheory.Integrable fO (μ.prod ν) :=
    (MeasureTheory.integrable_prod_iff hOmeas).2 ⟨hSlices, hOuter⟩
  have hμν : μ.prod ν = MeasureTheory.volume.restrict s := by
    dsimp [μ, ν, s]
    rw [MeasureTheory.Measure.prod_restrict, ← MeasureTheory.Measure.volume_eq_prod]
  change MeasureTheory.Integrable
    (fun p : ℝ × ℝ => criticalOriginalVolumeDensity n p.1 p.2)
    (MeasureTheory.volume.restrict s)
  rw [← hμν]
  exact hO

/-- The full original-coordinate critical hypersurface volume. -/
noncomputable def criticalOriginalTotalVolume (n : ℝ) : ℝ :=
  ∫ p in Set.Ioi 1 ×ˢ Set.Ioi 0,
    criticalOriginalVolumeDensity n p.1 p.2

/-- The full original-coordinate and transformed-coordinate critical volume
integrals agree. This is the product-measure transfer, not merely the
pointwise density/Jacobian identity or the equality of individual slices. -/
theorem criticalOriginalTotalVolume_eq_transformed
    {n : ℝ} (hn : 1 ≤ n) :
    criticalOriginalTotalVolume n = criticalTransformedTotalVolume n := by
  let μ : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi 1)
  let ν : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi 0)
  let s : Set (ℝ × ℝ) := Set.Ioi 1 ×ˢ Set.Ioi 0
  let fO : ℝ × ℝ → ℝ :=
    fun p => criticalOriginalVolumeDensity n p.1 p.2
  let fT : ℝ × ℝ → ℝ :=
    fun p => criticalTransformedVolumeDensity n p.1 p.2
  have hμν : μ.prod ν = MeasureTheory.volume.restrict s := by
    dsimp [μ, ν, s]
    rw [MeasureTheory.Measure.prod_restrict, ← MeasureTheory.Measure.volume_eq_prod]
  have hO : MeasureTheory.Integrable fO (μ.prod ν) := by
    have h := criticalOriginalVolumeDensity_integrableOn (n := n) hn
    rw [MeasureTheory.IntegrableOn, MeasureTheory.Measure.volume_eq_prod,
      ← MeasureTheory.Measure.prod_restrict] at h
    simpa [fO, μ, ν, s] using h
  have hT : MeasureTheory.Integrable fT (μ.prod ν) := by
    have h := criticalTransformedVolumeDensity_integrableOn (n := n) hn
    rw [MeasureTheory.IntegrableOn, MeasureTheory.Measure.volume_eq_prod,
      ← MeasureTheory.Measure.prod_restrict] at h
    simpa [fT, μ, ν, s] using h
  have hIter :
      (fun u : ℝ => ∫ r, fO (u, r) ∂ν) =ᵐ[μ]
        fun u => ∫ w, fT (u, w) ∂ν := by
    filter_upwards
      [MeasureTheory.ae_restrict_mem measurableSet_Ioi] with u hu
    change 1 < u at hu
    simpa [fO, fT, ν] using
      (criticalOriginalRadialSliceIntegral_eq (n := n) (u := u) hu)
  calc
    criticalOriginalTotalVolume n =
        ∫ p, fO p ∂(μ.prod ν) := by
      dsimp [criticalOriginalTotalVolume]
      rw [MeasureTheory.Measure.volume_eq_prod, ← MeasureTheory.Measure.prod_restrict]
    _ = ∫ u, ∫ r, fO (u, r) ∂ν ∂μ :=
      MeasureTheory.integral_prod fO hO
    _ = ∫ u, ∫ w, fT (u, w) ∂ν ∂μ :=
      MeasureTheory.integral_congr_ae hIter
    _ = criticalTransformedTotalVolume n := by
      symm
      dsimp [criticalTransformedTotalVolume, fT]
      rw [MeasureTheory.Measure.volume_eq_prod, ← MeasureTheory.Measure.prod_restrict]
      exact MeasureTheory.integral_prod fT hT

/-- The original-coordinate critical total volume is strictly positive.
Together with the integrability theorem, this establishes a finite,
strictly positive critical volume in the original coordinates. -/
theorem criticalOriginalTotalVolume_pos
    {n : ℝ} (hn : 1 ≤ n) :
    0 < criticalOriginalTotalVolume n := by
  rw [criticalOriginalTotalVolume_eq_transformed hn]
  exact criticalTransformedTotalVolume_pos hn



/-- The supercritical induced-volume density in the original (u,r)
coordinates, with the angular sphere factor omitted. This factor is finite
and strictly positive for every fixed finite integer n≥1, so it does not
affect finiteness or divergence. -/
noncomputable def supercriticalVolumeDensity (a n u r : ℝ) : ℝ :=
  Real.sqrt (radialGramDeterminant a u r) *
    (u * Real.sinh r) ^ (n - 1)

/-- On the unbounded strip u>2, r>1, every supercritical density is bounded
below by the same positive constant 2*sqrt(a-1), uniformly for all n≥1. -/
theorem supercriticalVolumeDensity_ge_const
    {a n u r : ℝ} (ha : 1 < a) (hn : 1 ≤ n)
    (hu : 2 < u) (hr : 1 < r) :
    2 * Real.sqrt (a - 1) ≤ supercriticalVolumeDensity a n u r := by
  have hu0 : 0 < u := by linarith
  have huSq : 1 < u ^ 2 := by nlinarith
  have hdom : 1 < a * u ^ 2 := by
    have hprod : 0 < (a - 1) * (u ^ 2 - 1) :=
      mul_pos (by linarith) (by linarith)
    nlinarith
  have hdet := radialGramDeterminantFactored_ge_supercritical
    (a := a) (u := u) (r := r) ha hu0 hdom
  have hdet' :
      u ^ 2 * (a - 1) ≤ radialGramDeterminant a u r := by
    rw [radialGramDeterminant_factorization]
    exact hdet
  have hrootEq :
      Real.sqrt (u ^ 2 * (a - 1)) = u * Real.sqrt (a - 1) := by
    rw [Real.sqrt_mul (sq_nonneg u), Real.sqrt_sq_eq_abs,
      abs_of_nonneg hu0.le]
  have hroot :
      2 * Real.sqrt (a - 1) ≤
        Real.sqrt (radialGramDeterminant a u r) := by
    calc
      2 * Real.sqrt (a - 1) ≤ u * Real.sqrt (a - 1) :=
        mul_le_mul_of_nonneg_right (by linarith) (Real.sqrt_nonneg _)
      _ = Real.sqrt (u ^ 2 * (a - 1)) := hrootEq.symm
      _ ≤ Real.sqrt (radialGramDeterminant a u r) :=
        Real.sqrt_le_sqrt hdet'
  have hsinh : 1 < Real.sinh r := by
    have h1 : (1 : ℝ) < Real.sinh 1 :=
      Real.self_lt_sinh_iff.mpr (by norm_num)
    exact lt_of_lt_of_le h1 (Real.sinh_le_sinh.mpr (le_of_lt hr))
  have hbase : 1 ≤ u * Real.sinh r := by
    have hprod : 0 < (u - 1) * (Real.sinh r - 1) :=
      mul_pos (by linarith) (by linarith)
    nlinarith
  have hpow : 1 ≤ (u * Real.sinh r) ^ (n - 1) := by
    calc
      (1 : ℝ) = (1 : ℝ) ^ (n - 1) := by simp
      _ ≤ (u * Real.sinh r) ^ (n - 1) :=
        Real.rpow_le_rpow (by norm_num) hbase (by linarith)
  unfold supercriticalVolumeDensity
  calc
    2 * Real.sqrt (a - 1) =
        (2 * Real.sqrt (a - 1)) * 1 := by ring
    _ ≤ Real.sqrt (radialGramDeterminant a u r) *
        (u * Real.sinh r) ^ (n - 1) :=
      mul_le_mul hroot hpow (by norm_num) (Real.sqrt_nonneg _)

/-- Extended-real induced volume over the full positive meridian branch
u > 1/sqrt(a), r > 0 of the supercritical hypersurface. -/
noncomputable def supercriticalTotalVolumeENN (a n : ℝ) : ENNReal :=
  ∫⁻ p in Set.Ioi (1 / Real.sqrt a) ×ˢ Set.Ioi 0,
    ENNReal.ofReal (supercriticalVolumeDensity a n p.1 p.2)

/-- For every real n≥1 and every a>1, the supercritical induced volume is
infinite. A fixed positive lower bound holds on the unbounded product strip
u>2, r>1, whose Lebesgue measure is infinite. -/
theorem supercriticalTotalVolumeENN_eq_top
    {a n : ℝ} (ha : 1 < a) (hn : 1 ≤ n) :
    supercriticalTotalVolumeENN a n = ⊤ := by
  let S : Set (ℝ × ℝ) := Set.Ioi 2 ×ˢ Set.Ioi 1
  let D : Set (ℝ × ℝ) := Set.Ioi (1 / Real.sqrt a) ×ˢ Set.Ioi 0
  let c : ℝ := 2 * Real.sqrt (a - 1)
  have hc : 0 < c := by
    dsimp [c]
    positivity
  have hSvol : MeasureTheory.volume S = ⊤ := by
    dsimp [S]
    rw [MeasureTheory.Measure.volume_eq_prod ℝ ℝ,
      MeasureTheory.Measure.prod_prod]
    simp
  have hconstant :
      (∫⁻ p in S, ENNReal.ofReal c ∂MeasureTheory.volume) = ⊤ := by
    have hcENN : ENNReal.ofReal c ≠ 0 :=
      ne_of_gt (ENNReal.ofReal_pos.mpr hc)
    rw [MeasureTheory.setLIntegral_const, hSvol]
    simp [hcENN]
  have hlower :
      (∫⁻ p in S, ENNReal.ofReal c ∂MeasureTheory.volume) ≤
        ∫⁻ p in S,
          ENNReal.ofReal (supercriticalVolumeDensity a n p.1 p.2)
          ∂MeasureTheory.volume := by
    apply MeasureTheory.setLIntegral_mono'
      (measurableSet_Ioi.prod measurableSet_Ioi)
    intro p hp
    change p.1 ∈ Set.Ioi 2 ∧ p.2 ∈ Set.Ioi 1 at hp
    exact ENNReal.ofReal_le_ofReal
      (supercriticalVolumeDensity_ge_const ha hn hp.1 hp.2)
  have hsqrtSq : (Real.sqrt a) ^ 2 = a :=
    Real.sq_sqrt (by linarith)
  have hsqrt : 1 < Real.sqrt a := by
    nlinarith [hsqrtSq, Real.sqrt_nonneg a]
  have hinv : 1 / Real.sqrt a < 1 := by
    have hsqrtPos : 0 < Real.sqrt a := by linarith
    rw [div_lt_iff₀ hsqrtPos]
    nlinarith
  have hsubset : S ⊆ D := by
    rintro ⟨u, r⟩ hp
    change 2 < u ∧ 1 < r at hp
    rcases hp with ⟨hu, hr⟩
    change 1 / Real.sqrt a < u ∧ 0 < r
    exact ⟨lt_trans hinv (lt_trans (by norm_num : (1 : ℝ) < 2) hu),
      lt_trans (by norm_num : (0 : ℝ) < 1) hr⟩
  have htail :
      (∫⁻ p in S,
        ENNReal.ofReal (supercriticalVolumeDensity a n p.1 p.2)
        ∂MeasureTheory.volume) ≤
      ∫⁻ p in D,
        ENNReal.ofReal (supercriticalVolumeDensity a n p.1 p.2)
        ∂MeasureTheory.volume :=
    MeasureTheory.lintegral_mono_set hsubset
  have htotal : (⊤ : ENNReal) ≤
      ∫⁻ p in D,
        ENNReal.ofReal (supercriticalVolumeDensity a n p.1 p.2)
        ∂MeasureTheory.volume := by
    calc
      (⊤ : ENNReal) = ∫⁻ p in S, ENNReal.ofReal c ∂MeasureTheory.volume :=
        hconstant.symm
      _ ≤ ∫⁻ p in S,
          ENNReal.ofReal (supercriticalVolumeDensity a n p.1 p.2)
          ∂MeasureTheory.volume := hlower
      _ ≤ ∫⁻ p in D,
          ENNReal.ofReal (supercriticalVolumeDensity a n p.1 p.2)
          ∂MeasureTheory.volume := htail
  dsimp [supercriticalTotalVolumeENN, D]
  exact top_unique htotal




/-- The supercritical branch volume restricted to the fixed common chart
u > 1, r > 0. This domain is independent of the value of a >= 1. -/
noncomputable def supercriticalCommonDomainTotalVolumeENN
    (a n : ℝ) : ENNReal :=
  ∫⁻ p in Set.Ioi 1 ×ˢ Set.Ioi 0,
    ENNReal.ofReal (supercriticalVolumeDensity a n p.1 p.2)

/-- The supercritical volume is already infinite on the fixed common chart
u > 1, r > 0. Thus the divergence is not caused by enlarging the coordinate
domain when a passes above one. -/
theorem supercriticalCommonDomainTotalVolumeENN_eq_top
    {a n : ℝ} (ha : 1 < a) (hn : 1 ≤ n) :
    supercriticalCommonDomainTotalVolumeENN a n = ⊤ := by
  let S : Set (ℝ × ℝ) := Set.Ioi 2 ×ˢ Set.Ioi 1
  let D : Set (ℝ × ℝ) := Set.Ioi 1 ×ˢ Set.Ioi 0
  let c : ℝ := 2 * Real.sqrt (a - 1)
  have hc : 0 < c := by
    dsimp [c]
    positivity
  have hSvol : MeasureTheory.volume S = ⊤ := by
    dsimp [S]
    rw [MeasureTheory.Measure.volume_eq_prod ℝ ℝ,
      MeasureTheory.Measure.prod_prod]
    simp
  have hconstant :
      (∫⁻ p in S, ENNReal.ofReal c ∂MeasureTheory.volume) = ⊤ := by
    have hcENN : ENNReal.ofReal c ≠ 0 :=
      ne_of_gt (ENNReal.ofReal_pos.mpr hc)
    rw [MeasureTheory.setLIntegral_const, hSvol]
    simp [hcENN]
  have hlower :
      (∫⁻ p in S, ENNReal.ofReal c ∂MeasureTheory.volume) ≤
        ∫⁻ p in S,
          ENNReal.ofReal (supercriticalVolumeDensity a n p.1 p.2)
          ∂MeasureTheory.volume := by
    apply MeasureTheory.setLIntegral_mono'
      (measurableSet_Ioi.prod measurableSet_Ioi)
    intro p hp
    change p.1 ∈ Set.Ioi 2 ∧ p.2 ∈ Set.Ioi 1 at hp
    exact ENNReal.ofReal_le_ofReal
      (supercriticalVolumeDensity_ge_const ha hn hp.1 hp.2)
  have hsubset : S ⊆ D := by
    rintro ⟨u, r⟩ hp
    change 2 < u ∧ 1 < r at hp
    change 1 < u ∧ 0 < r
    constructor
    · linarith
    · linarith
  have htail :
      (∫⁻ p in S,
        ENNReal.ofReal (supercriticalVolumeDensity a n p.1 p.2)
        ∂MeasureTheory.volume) ≤
      ∫⁻ p in D,
        ENNReal.ofReal (supercriticalVolumeDensity a n p.1 p.2)
        ∂MeasureTheory.volume :=
    MeasureTheory.lintegral_mono_set hsubset
  have htotal : (⊤ : ENNReal) ≤
      ∫⁻ p in D,
        ENNReal.ofReal (supercriticalVolumeDensity a n p.1 p.2)
        ∂MeasureTheory.volume := by
    calc
      (⊤ : ENNReal) = ∫⁻ p in S, ENNReal.ofReal c ∂MeasureTheory.volume :=
        hconstant.symm
      _ ≤ ∫⁻ p in S,
          ENNReal.ofReal (supercriticalVolumeDensity a n p.1 p.2)
          ∂MeasureTheory.volume := hlower
      _ ≤ ∫⁻ p in D,
          ENNReal.ofReal (supercriticalVolumeDensity a n p.1 p.2)
          ∂MeasureTheory.volume := htail
  dsimp [supercriticalCommonDomainTotalVolumeENN, D]
  exact top_unique htotal



/-! ## The reflected meridian branch

The map which changes the sign of the final ambient coordinate, Z ↦ -Z,
is an isometry of the ambient Minkowski space. The following declarations
record its effect on the immersion differential, radial Gram determinant,
and induced-volume density. The two branch-labelled copies are kept
separate when their total measures are added.
-/

/-- The height of the reflected (negative-Z) meridian branch. -/
noncomputable def reflectedSurfaceHeight (a u r : ℝ) : ℝ :=
  -surfaceHeight a u r

/-- The original positive-branch height stays strictly above Z=0
throughout the open interior parameter domain. -/
theorem surfaceHeight_pos {a u r : ℝ}
    (ha : 0 < a) (hu : 0 < u) (hdom : 1 < a * u ^ 2) :
    0 < surfaceHeight a u r := by
  have hrad := curveProfile_radicand_pos ha hu hdom
  have hf : 0 < curveProfile a u := Real.sqrt_pos.2 hrad
  have hd := profileGap_pos ha hu hdom
  have hA := taperWeight_le_one u r
  have hterm :
      0 ≤ profileGap a u * (1 - taperWeight u r) :=
    mul_nonneg hd.le (sub_nonneg.mpr hA)
  have hdecomp :
      surfaceHeight a u r =
        curveProfile a u + profileGap a u * (1 - taperWeight u r) := by
    unfold surfaceHeight profileGap
    ring
  rw [hdecomp]
  linarith

/-- The reflected branch stays strictly below Z=0 on the same open domain. -/
theorem reflectedSurfaceHeight_neg {a u r : ℝ}
    (ha : 0 < a) (hu : 0 < u) (hdom : 1 < a * u ^ 2) :
    reflectedSurfaceHeight a u r < 0 := by
  have h := surfaceHeight_pos (a := a) (u := u) (r := r) ha hu hdom
  unfold reflectedSurfaceHeight
  linarith


/-- At the natural lower endpoint u = 1/sqrt(a), the positive-branch
height has the exact boundary value 1 - exp(-r^2/a). -/
theorem surfaceHeight_at_natural_meridian_endpoint
    {a r : ℝ} (ha : 0 < a) :
    surfaceHeight a (1 / Real.sqrt a) r =
      1 - Real.exp (-(r ^ 2 / a)) := by
  have hsqrt : 0 < Real.sqrt a := Real.sqrt_pos.2 ha
  have hu : 0 < 1 / Real.sqrt a := div_pos one_pos hsqrt
  have hu_sq : (1 / Real.sqrt a) ^ 2 = 1 / a := by
    rw [div_pow, one_pow, Real.sq_sqrt (le_of_lt ha)]
  have hau : a * (1 / Real.sqrt a) ^ 2 = 1 := by
    rw [hu_sq]
    field_simp [ha.ne']
  have hcurve : curveProfile a (1 / Real.sqrt a) = 0 := by
    unfold curveProfile
    rw [hau]
    norm_num
  have hasym : asymptoticProfile a (1 / Real.sqrt a) = 1 := by
    have h := asymptoticProfile_eq_sqrt_product ha hu
    rw [hau] at h
    simpa using h
  have hgap : profileGap a (1 / Real.sqrt a) = 1 := by
    unfold profileGap
    rw [hasym, hcurve]
    norm_num
  have htaper :
      taperWeight (1 / Real.sqrt a) r =
        Real.exp (-(r ^ 2 / a)) := by
    have harg : ((1 / Real.sqrt a) * r) ^ 2 = r ^ 2 / a := by
      rw [mul_pow, hu_sq]
      ring
    unfold taperWeight taperArgument
    rw [harg]
  unfold surfaceHeight
  rw [hasym, hgap, htaper]
  ring

/-- The two reflected branches have distinct boundary heights at every
positive transverse radius on the natural lower meridian endpoint. Thus
reflection alone does not glue their lower boundary curves together. -/
theorem reflectedBranches_boundary_heights_ne
    {a r : ℝ} (ha : 0 < a) (hr : 0 < r) :
    surfaceHeight a (1 / Real.sqrt a) r ≠
      reflectedSurfaceHeight a (1 / Real.sqrt a) r := by
  have hpos :
      0 < surfaceHeight a (1 / Real.sqrt a) r := by
    rw [surfaceHeight_at_natural_meridian_endpoint ha]
    have hfrac : 0 < r ^ 2 / a :=
      div_pos (sq_pos_of_pos hr) ha
    apply sub_pos.mpr
    exact Real.exp_lt_one_iff.mpr (by linarith)
  unfold reflectedSurfaceHeight
  linarith

/-- At fixed Milne parameters, the positive and reflected branch heights
are distinct; they lie on opposite sides of the plane Z=0. -/
theorem reflectedBranches_height_ne {a u r : ℝ}
    (ha : 0 < a) (hu : 0 < u) (hdom : 1 < a * u ^ 2) :
    surfaceHeight a u r ≠ reflectedSurfaceHeight a u r := by
  have h := surfaceHeight_pos (a := a) (u := u) (r := r) ha hu hdom
  unfold reflectedSurfaceHeight
  intro heq
  linarith

/-- The reflected immersion has the negative of the positive-branch
partial derivative in the meridian coordinate. -/
theorem reflectedSurfaceHeight_hasDerivAt_u {a u r : ℝ}
    (ha : 0 < a) (hu : 0 < u) (hdom : 1 < a * u ^ 2) :
    HasDerivAt (fun s : ℝ => reflectedSurfaceHeight a s r)
      (-heightU a u r) u := by
  change HasDerivAt (fun s : ℝ => -surfaceHeight a s r)
    (-heightU a u r) u
  exact (surfaceHeight_hasDerivAt_u ha hu hdom).neg

/-- The reflected immersion has the negative of the positive-branch
partial derivative in the transverse coordinate. -/
theorem reflectedSurfaceHeight_hasDerivAt_r {a u r : ℝ} :
    HasDerivAt (reflectedSurfaceHeight a u)
      (-heightR a u r) r := by
  change HasDerivAt (fun s : ℝ => -surfaceHeight a u s)
    (-heightR a u r) r
  exact (surfaceHeight_hasDerivAt_r (a := a) (u := u) (r := r)).neg

/-- Radial Gram determinant computed using the reflected height derivatives. -/
noncomputable def reflectedRadialGramDeterminant (a u r : ℝ) : ℝ :=
  u ^ 2 * ((-heightU a u r) ^ 2 - 1) - (-heightR a u r) ^ 2

/-- Reflection in Z leaves the induced radial Gram determinant unchanged. -/
theorem reflectedRadialGramDeterminant_eq (a u r : ℝ) :
    reflectedRadialGramDeterminant a u r =
      radialGramDeterminant a u r := by
  unfold reflectedRadialGramDeterminant radialGramDeterminant
  ring

/-- Induced-volume density computed from the reflected immersion. -/
noncomputable def reflectedVolumeDensity (a n u r : ℝ) : ℝ :=
  Real.sqrt (reflectedRadialGramDeterminant a u r) *
    (u * Real.sinh r) ^ (n - 1)

/-- The positive and reflected branches have exactly the same local
induced-volume density, including the hyperbolic angular factor. -/
theorem reflectedVolumeDensity_eq_supercritical (a n u r : ℝ) :
    reflectedVolumeDensity a n u r =
      supercriticalVolumeDensity a n u r := by
  unfold reflectedVolumeDensity supercriticalVolumeDensity
  rw [reflectedRadialGramDeterminant_eq]

/-- At the critical parameter, the reflected density is exactly the
already formalized original-coordinate critical density. -/
theorem reflectedCriticalVolumeDensity_eq (n u r : ℝ) :
    reflectedVolumeDensity 1 n u r =
      criticalOriginalVolumeDensity n u r := by
  rw [reflectedVolumeDensity_eq_supercritical]
  rfl

/-- Total critical volume on the reflected branch, using the same open
meridian/transverse quadrant as the positive branch. -/
noncomputable def reflectedCriticalTotalVolume (n : ℝ) : ℝ :=
  ∫ p in Set.Ioi 1 ×ˢ Set.Ioi 0,
    reflectedVolumeDensity 1 n p.1 p.2

/-- Reflection preserves the full critical branch integral exactly. -/
theorem reflectedCriticalTotalVolume_eq (n : ℝ) :
    reflectedCriticalTotalVolume n = criticalOriginalTotalVolume n := by
  unfold reflectedCriticalTotalVolume criticalOriginalTotalVolume
  apply MeasureTheory.setIntegral_congr_fun
    (measurableSet_Ioi.prod measurableSet_Ioi)
  intro p hp
  exact reflectedCriticalVolumeDensity_eq n p.1 p.2

/-- The branch-labelled critical total is the sum of the positive and
negative meridian branch measures. -/
noncomputable def twoBranchCriticalTotalVolume (n : ℝ) : ℝ :=
  criticalOriginalTotalVolume n + reflectedCriticalTotalVolume n

/-- The two critical branch measures add to exactly twice the one-branch
measure; no factor of two is assumed or inserted into either density. -/
theorem twoBranchCriticalTotalVolume_eq_two (n : ℝ) :
    twoBranchCriticalTotalVolume n =
      2 * criticalOriginalTotalVolume n := by
  unfold twoBranchCriticalTotalVolume
  rw [reflectedCriticalTotalVolume_eq]
  ring

/-- The two-branch critical volume is finite and strictly positive:
finiteness follows from the real-valued integrable branch integral, and
strict positivity follows from the positive-branch theorem. -/
theorem twoBranchCriticalTotalVolume_pos
    {n : ℝ} (hn : 1 ≤ n) :
    0 < twoBranchCriticalTotalVolume n := by
  rw [twoBranchCriticalTotalVolume_eq_two]
  exact mul_pos (by norm_num) (criticalOriginalTotalVolume_pos hn)

/-- Extended-real total volume on the reflected supercritical branch,
over the full natural domain u > 1/sqrt(a), r > 0. -/
noncomputable def reflectedSupercriticalTotalVolumeENN
    (a n : ℝ) : ENNReal :=
  ∫⁻ p in Set.Ioi (1 / Real.sqrt a) ×ˢ Set.Ioi 0,
    ENNReal.ofReal (reflectedVolumeDensity a n p.1 p.2)

/-- The reflected supercritical branch has exactly the same extended-real
volume as the positive branch, by pointwise equality of the densities. -/
theorem reflectedSupercriticalTotalVolumeENN_eq
    {a n : ℝ} (ha : 1 < a) :
    reflectedSupercriticalTotalVolumeENN a n =
      supercriticalTotalVolumeENN a n := by
  unfold reflectedSupercriticalTotalVolumeENN supercriticalTotalVolumeENN
  apply MeasureTheory.setLIntegral_congr_fun
    (measurableSet_Ioi.prod measurableSet_Ioi)
  intro p hp
  exact congrArg ENNReal.ofReal
    (reflectedVolumeDensity_eq_supercritical a n p.1 p.2)

/-- The branch-labelled supercritical total is the sum of the two reflected
branch measures. -/
noncomputable def twoBranchSupercriticalTotalVolumeENN
    (a n : ℝ) : ENNReal :=
  supercriticalTotalVolumeENN a n +
    reflectedSupercriticalTotalVolumeENN a n

/-- The two supercritical branch measures add to exactly twice the
positive-branch measure. -/
theorem twoBranchSupercriticalTotalVolumeENN_eq_two
    {a n : ℝ} (ha : 1 < a) :
    twoBranchSupercriticalTotalVolumeENN a n =
      2 * supercriticalTotalVolumeENN a n := by
  unfold twoBranchSupercriticalTotalVolumeENN
  rw [reflectedSupercriticalTotalVolumeENN_eq ha]
  exact (two_mul (supercriticalTotalVolumeENN a n)).symm

/-- The full two-branch supercritical volume is infinite for every a>1
and every finite section dimension n≥1. -/
theorem twoBranchSupercriticalTotalVolumeENN_eq_top
    {a n : ℝ} (ha : 1 < a) (hn : 1 ≤ n) :
    twoBranchSupercriticalTotalVolumeENN a n = ⊤ := by
  rw [twoBranchSupercriticalTotalVolumeENN_eq_two ha,
    supercriticalTotalVolumeENN_eq_top ha hn]
  simp







/-- The reflected branch volume on the same fixed common chart u > 1, r > 0. -/
noncomputable def reflectedSupercriticalCommonDomainTotalVolumeENN
    (a n : ℝ) : ENNReal :=
  ∫⁻ p in Set.Ioi 1 ×ˢ Set.Ioi 0,
    ENNReal.ofReal (reflectedVolumeDensity a n p.1 p.2)

/-- Reflection leaves the common-domain supercritical volume unchanged. -/
theorem reflectedSupercriticalCommonDomainTotalVolumeENN_eq
    (a n : ℝ) :
    reflectedSupercriticalCommonDomainTotalVolumeENN a n =
      supercriticalCommonDomainTotalVolumeENN a n := by
  unfold reflectedSupercriticalCommonDomainTotalVolumeENN
    supercriticalCommonDomainTotalVolumeENN
  apply MeasureTheory.setLIntegral_congr_fun
    (measurableSet_Ioi.prod measurableSet_Ioi)
  intro p hp
  exact congrArg ENNReal.ofReal
    (reflectedVolumeDensity_eq_supercritical a n p.1 p.2)

/-- Both reflected branches together, measured on the fixed common chart. -/
noncomputable def twoBranchSupercriticalCommonDomainTotalVolumeENN
    (a n : ℝ) : ENNReal :=
  supercriticalCommonDomainTotalVolumeENN a n +
    reflectedSupercriticalCommonDomainTotalVolumeENN a n

/-- The two-branch supercritical volume is infinite on the same common
coordinate domain for every a > 1 and n >= 1. -/
theorem twoBranchSupercriticalCommonDomainTotalVolumeENN_eq_top
    {a n : ℝ} (ha : 1 < a) (hn : 1 ≤ n) :
    twoBranchSupercriticalCommonDomainTotalVolumeENN a n = ⊤ := by
  rw [twoBranchSupercriticalCommonDomainTotalVolumeENN,
    reflectedSupercriticalCommonDomainTotalVolumeENN_eq,
    supercriticalCommonDomainTotalVolumeENN_eq_top ha hn]
  simp


/-! ## Signed rapidity and the three-dimensional centre

For the three-dimensional member (n = 1), the Milne radial coordinate can
be replaced by signed rapidity eta in the whole real line:
(T,X) = (u cosh eta, u sinh eta). This removes the polar-coordinate seam
at eta = 0. The Gaussian profile is even and smooth in eta. We also prove
that the Milne pair uniquely determines (u,eta) on the future cone, so the
two reflected Z branches are genuinely disjoint embedded parameter sheets
in 2+1 dimensional Minkowski space.
-/

/-- The Gaussian-tapered height is even in signed rapidity. -/
theorem surfaceHeight_even (a u r : ℝ) :
    surfaceHeight a u (-r) = surfaceHeight a u r := by
  have hsq : (u * -r) ^ 2 = (u * r) ^ 2 := by ring
  simp [surfaceHeight, taperWeight, taperArgument, hsq]

/-- At fixed meridian parameter, the height is smooth through the
signed-rapidity centre eta = 0. -/
theorem surfaceHeight_contDiff_rapidity (a u : ℝ) :
    ContDiff ℝ ⊤ (surfaceHeight a u) := by
  unfold surfaceHeight profileGap asymptoticProfile taperWeight taperArgument
  fun_prop

/-- The derivative of the height in signed rapidity vanishes at the
hyperbolic centre. -/
theorem surfaceHeight_hasDerivAt_rapidity_center (a u : ℝ) :
    HasDerivAt (surfaceHeight a u) 0 0 := by
  have h := surfaceHeight_hasDerivAt_r (a := a) (u := u) (r := 0)
  simpa [heightR, taperArgument] using h

/-- The hyperbolic identity recovers the squared Milne radius from
the ambient time and one-dimensional spatial coordinate. -/
theorem milne_radius_sq (u eta : ℝ) :
    (u * Real.cosh eta) ^ 2 - (u * Real.sinh eta) ^ 2 = u ^ 2 := by
  rw [mul_pow, mul_pow, ← mul_sub]
  rw [Real.cosh_sq_sub_sinh_sq]
  ring

/-- On the future Milne cone, the pair (T,X) uniquely determines
the positive radius u and signed rapidity eta. -/
theorem milneCoordinates_injective {u v eta xi : ℝ}
    (hu : 0 < u) (hv : 0 < v)
    (hT : u * Real.cosh eta = v * Real.cosh xi)
    (hX : u * Real.sinh eta = v * Real.sinh xi) :
    u = v ∧ eta = xi := by
  have hT2 := congrArg (fun z : ℝ => z ^ 2) hT
  have hX2 := congrArg (fun z : ℝ => z ^ 2) hX
  have hsquare : u ^ 2 = v ^ 2 := by
    have huId := milne_radius_sq u eta
    have hvId := milne_radius_sq v xi
    nlinarith
  have hsum : 0 < u + v := add_pos hu hv
  have hprod : (u - v) * (u + v) = 0 := by nlinarith [hsquare]
  have hdiff : u - v = 0 :=
    (mul_eq_zero.mp hprod).resolve_right (ne_of_gt hsum)
  have huv : u = v := by linarith
  subst v
  have hsinh : Real.sinh eta = Real.sinh xi := by
    exact (mul_left_cancel₀ hu.ne') hX
  exact ⟨rfl, Real.sinh_inj.mp hsinh⟩

/-- The positive-Z 2+1-dimensional immersion, parametrized by
positive Milne radius and signed rapidity. -/
noncomputable def positiveRapidImmersion (a u eta : ℝ) :
    ℝ × (ℝ × ℝ) :=
  (u * Real.cosh eta, (u * Real.sinh eta, surfaceHeight a u eta))

/-- The reflected negative-Z 2+1-dimensional immersion. -/
noncomputable def negativeRapidImmersion (a u eta : ℝ) :
    ℝ × (ℝ × ℝ) :=
  (u * Real.cosh eta,
    (u * Real.sinh eta, reflectedSurfaceHeight a u eta))

/-- The positive-Z parametrization is injective in its Milne parameters. -/
theorem positiveRapidImmersion_injective
    {a u v eta xi : ℝ} (hu : 0 < u) (hv : 0 < v)
    (h : positiveRapidImmersion a u eta =
      positiveRapidImmersion a v xi) :
    u = v ∧ eta = xi := by
  have hT : u * Real.cosh eta = v * Real.cosh xi := by
    simpa [positiveRapidImmersion] using congrArg Prod.fst h
  have hX : u * Real.sinh eta = v * Real.sinh xi := by
    simpa [positiveRapidImmersion] using
      congrArg (fun p : ℝ × (ℝ × ℝ) => p.2.1) h
  exact milneCoordinates_injective hu hv hT hX

/-- The negative-Z parametrization is injective in its Milne parameters. -/
theorem negativeRapidImmersion_injective
    {a u v eta xi : ℝ} (hu : 0 < u) (hv : 0 < v)
    (h : negativeRapidImmersion a u eta =
      negativeRapidImmersion a v xi) :
    u = v ∧ eta = xi := by
  have hT : u * Real.cosh eta = v * Real.cosh xi := by
    simpa [negativeRapidImmersion] using congrArg Prod.fst h
  have hX : u * Real.sinh eta = v * Real.sinh xi := by
    simpa [negativeRapidImmersion] using
      congrArg (fun p : ℝ × (ℝ × ℝ) => p.2.1) h
  exact milneCoordinates_injective hu hv hT hX

/-- The positive-Z and negative-Z 2+1-dimensional sheets have disjoint
images on the natural interior domain: their common Milne coordinates
would force equal parameters, while their Z coordinates have opposite
strict signs. -/
theorem rapidImmersion_branches_disjoint
    {a u v eta xi : ℝ} (ha : 0 < a)
    (hu : 0 < u) (hv : 0 < v)
    (hdomu : 1 < a * u ^ 2) (hdomv : 1 < a * v ^ 2)
    (h : positiveRapidImmersion a u eta =
      negativeRapidImmersion a v xi) : False := by
  have hT : u * Real.cosh eta = v * Real.cosh xi := by
    simpa [positiveRapidImmersion, negativeRapidImmersion] using
      congrArg Prod.fst h
  have hX : u * Real.sinh eta = v * Real.sinh xi := by
    simpa [positiveRapidImmersion, negativeRapidImmersion] using
      congrArg (fun p : ℝ × (ℝ × ℝ) => p.2.1) h
  rcases milneCoordinates_injective hu hv hT hX with ⟨rfl, rfl⟩
  have hZ := congrArg (fun p : ℝ × (ℝ × ℝ) => p.2.2) h
  dsimp [positiveRapidImmersion, negativeRapidImmersion,
    reflectedSurfaceHeight] at hZ
  have hpos := surfaceHeight_pos (a := a) (u := u) (r := eta) ha hu hdomu
  linarith


/-! ## The physical three-dimensional spatial slice in 3+1 dimensions

For n = 2, the transverse hyperbolic coordinates have one angular
coordinate theta. The ambient Minkowski coordinates are
(T, X, Y, Z), and the two meridian branches are obtained by reflecting Z.
The induced Riemannian metric on either branch is recorded by the quadratic
form below. Its radial determinant is the already formalized
radialGramDeterminant, while the angular coefficient is (u sinh r)^2.
-/

/-- The induced three-dimensional spatial quadratic form for the n = 2
member, in coordinates (u, r, theta). -/
noncomputable def spatialMetric3DQuadraticForm
    (a u r du dr dtheta : ℝ) : ℝ :=
  (heightU a u r ^ 2 - 1) * du ^ 2
    + 2 * heightU a u r * heightR a u r * du * dr
    + (u ^ 2 + heightR a u r ^ 2) * dr ^ 2
    + (u * Real.sinh r) ^ 2 * dtheta ^ 2

/-- Away from the polar axis, the n = 2 induced spatial metric is
strictly positive on every nonzero tangent vector. This is the
three-dimensional Riemannian slice in 3+1-dimensional Minkowski space. -/
theorem spatialMetric3DQuadraticForm_pos
    {a u r du dr dtheta : ℝ}
    (ha : 1 ≤ a) (hu : 0 < u) (hdom : 1 < a * u ^ 2)
    (hsinh : 0 < Real.sinh r)
    (hnonzero : du ≠ 0 ∨ dr ≠ 0 ∨ dtheta ≠ 0) :
    0 < spatialMetric3DQuadraticForm a u r du dr dtheta := by
  by_cases hradial : du ≠ 0 ∨ dr ≠ 0
  · have hradialPos :=
      radialBlockQuadraticForm_pos (a := a) (u := u) (r := r)
        (x := du) (y := dr) ha hu hdom hradial
    have hangularNonneg :
        0 ≤ (u * Real.sinh r) ^ 2 * dtheta ^ 2 := by
      positivity
    unfold spatialMetric3DQuadraticForm
    linarith
  · have hdu : du = 0 := by
      by_contra h
      exact hradial (Or.inl h)
    have hdr : dr = 0 := by
      by_contra h
      exact hradial (Or.inr h)
    have hdtheta : dtheta ≠ 0 := by
      rcases hnonzero with h | h | h
      · exact (h hdu).elim
      · exact (h hdr).elim
      · exact h
    have hangular :
        0 < (u * Real.sinh r) ^ 2 * dtheta ^ 2 := by
      exact mul_pos (sq_pos_of_ne_zero (mul_ne_zero hu.ne' hsinh.ne'))
        (sq_pos_of_ne_zero hdtheta)
    unfold spatialMetric3DQuadraticForm
    rw [hdu, hdr]
    simpa using hangular

/-- The local proper-volume density of the n = 2 spatial slice in
coordinates (u, r, theta), before integration over theta. -/
noncomputable def spatialVolumeDensity3D (a u r : ℝ) : ℝ :=
  Real.sqrt (radialGramDeterminant a u r) * (u * Real.sinh r)

/-- Determinant of the complete three-dimensional induced spatial
metric in coordinates (u,r,theta). -/
noncomputable def spatialMetric3DDeterminant (a u r : ℝ) : ℝ :=
  ((heightU a u r ^ 2 - 1) * (u ^ 2 + heightR a u r ^ 2)
    - (heightU a u r * heightR a u r) ^ 2) *
      (u * Real.sinh r) ^ 2

/-- The 3x3 metric determinant factors into the radial Gram determinant
times the squared angular scale. -/
theorem spatialMetric3DDeterminant_eq_radialGramDeterminant
    (a u r : ℝ) :
    spatialMetric3DDeterminant a u r =
      radialGramDeterminant a u r * (u * Real.sinh r) ^ 2 := by
  unfold spatialMetric3DDeterminant radialGramDeterminant
  ring

/-- The full spatial metric determinant is strictly positive on the
interior polar chart. -/
theorem spatialMetric3DDeterminant_pos
    {a u r : ℝ} (ha : 1 ≤ a) (hu : 0 < u)
    (hdom : 1 < a * u ^ 2) (hsinh : 0 < Real.sinh r) :
    0 < spatialMetric3DDeterminant a u r := by
  rw [spatialMetric3DDeterminant_eq_radialGramDeterminant]
  exact mul_pos
    (radialGramDeterminant_pos (a := a) (u := u) (r := r) ha hu hdom)
    (sq_pos_of_ne_zero (mul_ne_zero hu.ne' hsinh.ne'))

/-- The previously used local volume density is exactly the square root
of the determinant of the complete 3x3 spatial metric, expressed as a
squared identity to avoid choosing a square-root branch implicitly. -/
theorem spatialVolumeDensity3D_sq_eq_spatialMetric3DDeterminant
    {a u r : ℝ} (ha : 1 ≤ a) (hu : 0 < u)
    (hdom : 1 < a * u ^ 2) (hsinh : 0 < Real.sinh r) :
    (spatialVolumeDensity3D a u r) ^ 2 =
      spatialMetric3DDeterminant a u r := by
  have hrad : 0 < radialGramDeterminant a u r :=
    radialGramDeterminant_pos (a := a) (u := u) (r := r) ha hu hdom
  rw [spatialVolumeDensity3D,
    spatialMetric3DDeterminant_eq_radialGramDeterminant,
    mul_pow, Real.sq_sqrt (le_of_lt hrad)]

/-- The n = 2 radial density of the three-dimensional spatial metric
is exactly the already formalized induced-volume density. The finite angular
factor 2*pi is omitted here, as in the dimension-parameterized classification. -/
theorem spatialVolumeDensity3D_eq_supercritical
    (a u r : ℝ) :
    spatialVolumeDensity3D a u r =
      supercriticalVolumeDensity a 2 u r := by
  simp [spatialVolumeDensity3D, supercriticalVolumeDensity,
    show (2 : ℝ) - 1 = 1 by norm_num]

/-- At the critical parameter, the three-dimensional density agrees with
the original-coordinate critical density for n = 2. -/
theorem spatialVolumeDensity3D_eq_critical
    (u r : ℝ) :
    spatialVolumeDensity3D 1 u r =
      criticalOriginalVolumeDensity 2 u r := by
  simp [spatialVolumeDensity3D, criticalOriginalVolumeDensity,
    show (2 : ℝ) - 1 = 1 by norm_num]


/-- The three-dimensional spatial volume density is strictly positive
on the interior polar chart for every a >= 1. -/
theorem spatialVolumeDensity3D_pos
    {a u r : ℝ} (ha : 1 ≤ a) (hu : 0 < u)
    (hdom : 1 < a * u ^ 2) (hsinh : 0 < Real.sinh r) :
    0 < spatialVolumeDensity3D a u r := by
  have hdet := radialGramDeterminant_pos (a := a) (u := u) (r := r) ha hu hdom
  unfold spatialVolumeDensity3D
  exact mul_pos (Real.sqrt_pos.2 hdet) (mul_pos hu hsinh)


/-- The spatial metric with the geometric parameter promoted to a
proper-time function a(t). -/
noncomputable def timeDependentSpatialMetric3DQuadraticForm
    (a : ℝ → ℝ) (t u r du dr dtheta : ℝ) : ℝ :=
  spatialMetric3DQuadraticForm (a t) u r du dr dtheta

/-- Every time slice remains strictly Riemannian on the interior polar
chart whenever a(t) >= 1 and the original radial-domain hypotheses hold. -/
theorem timeDependentSpatialMetric3DQuadraticForm_pos
    {a : ℝ → ℝ} {t u r du dr dtheta : ℝ}
    (ha : 1 ≤ a t) (hu : 0 < u) (hdom : 1 < a t * u ^ 2)
    (hsinh : 0 < Real.sinh r)
    (hnonzero : du ≠ 0 ∨ dr ≠ 0 ∨ dtheta ≠ 0) :
    0 < timeDependentSpatialMetric3DQuadraticForm
      a t u r du dr dtheta := by
  exact spatialMetric3DQuadraticForm_pos ha hu hdom hsinh hnonzero

/-- The corresponding proper spatial-volume density on each time slice. -/
noncomputable def timeDependentSpatialVolumeDensity3D
    (a : ℝ → ℝ) (t u r : ℝ) : ℝ :=
  spatialVolumeDensity3D (a t) u r

theorem timeDependentSpatialVolumeDensity3D_pos
    {a : ℝ → ℝ} {t u r : ℝ}
    (ha : 1 ≤ a t) (hu : 0 < u)
    (hdom : 1 < a t * u ^ 2) (hsinh : 0 < Real.sinh r) :
    0 < timeDependentSpatialVolumeDensity3D a t u r := by
  exact spatialVolumeDensity3D_pos ha hu hdom hsinh

/--
A first genuine 3+1 spacetime ansatz in synchronous (unit-lapse, zero-shift)
coordinates, in units c = 1:
  ds^2 = -dt^2 + h_ij(a(t),u,r,theta) dq^i dq^j.
The spatial geometry is the previously derived 3D metric, not a rescaled
Euclidean metric and not a hypersurface identified with the whole spacetime.
Einstein's equations will determine the allowed a(t) and source.
-/
noncomputable def spacetimeMetric3DQuadraticForm
    (a : ℝ → ℝ) (t u r dt du dr dtheta : ℝ) : ℝ :=
  -(dt ^ 2) +
    timeDependentSpatialMetric3DQuadraticForm
      a t u r du dr dtheta

/-- The proper-time coordinate direction is timelike. -/
theorem spacetimeMetric3D_time_direction_negative
    (a : ℝ → ℝ) (t u r dt : ℝ) (hdt : dt ≠ 0) :
    spacetimeMetric3DQuadraticForm a t u r dt 0 0 0 < 0 := by
  simp [spacetimeMetric3DQuadraticForm,
    timeDependentSpatialMetric3DQuadraticForm,
    spatialMetric3DQuadraticForm]
  nlinarith [sq_pos_of_ne_zero hdt]

/-- Every nonzero purely spatial direction is spacelike on an admissible
time slice. Together with the negative proper-time direction this gives
the (-,+,+,+) signature in synchronous coordinates. -/
theorem spacetimeMetric3D_spatial_direction_positive
    {a : ℝ → ℝ} {t u r du dr dtheta : ℝ}
    (ha : 1 ≤ a t) (hu : 0 < u) (hdom : 1 < a t * u ^ 2)
    (hsinh : 0 < Real.sinh r)
    (hnonzero : du ≠ 0 ∨ dr ≠ 0 ∨ dtheta ≠ 0) :
    0 < spacetimeMetric3DQuadraticForm a t u r 0 du dr dtheta := by
  simpa [spacetimeMetric3DQuadraticForm] using
    timeDependentSpatialMetric3DQuadraticForm_pos
      ha hu hdom hsinh hnonzero



/-! ## ADM extrinsic curvature in synchronous proper time

We use the sign convention K_ij = +(1/2) ∂_t h_ij. Since the lapse is
one and the shift is zero, these are one half of the time derivatives of
the spatial metric components. The definitions below keep the full
dependence on the unknown parameter history a(t).
-/

/-- The uu component: one half the time derivative of h_uu = F_u^2 - 1. -/
noncomputable def extrinsicCurvature3DUU
    (a : ℝ → ℝ) (t u r : ℝ) : ℝ :=
  (1 / 2 : ℝ) *
    deriv (fun s : ℝ => heightU (a s) u r ^ 2 - 1) t

/-- The ur component: one half the time derivative of h_ur = F_u F_r. -/
noncomputable def extrinsicCurvature3DUR
    (a : ℝ → ℝ) (t u r : ℝ) : ℝ :=
  (1 / 2 : ℝ) *
    deriv (fun s : ℝ =>
      heightU (a s) u r * heightR (a s) u r) t

/-- The rr component: one half the time derivative of h_rr = u^2 + F_r^2. -/
noncomputable def extrinsicCurvature3DRR
    (a : ℝ → ℝ) (t u r : ℝ) : ℝ :=
  (1 / 2 : ℝ) *
    deriv (fun s : ℝ => u ^ 2 + heightR (a s) u r ^ 2) t

/-- The angular metric coefficient u^2 sinh(r)^2 is independent of time. -/
noncomputable def extrinsicCurvature3DThetaTheta
    (a : ℝ → ℝ) (t u r : ℝ) : ℝ :=
  (1 / 2 : ℝ) *
    deriv (fun _s : ℝ => (u * Real.sinh r) ^ 2) t

theorem extrinsicCurvature3DThetaTheta_eq_zero
    (a : ℝ → ℝ) (t u r : ℝ) :
    extrinsicCurvature3DThetaTheta a t u r = 0 := by
  simp [extrinsicCurvature3DThetaTheta]

/--
The trace K = h^{ij} K_ij. The angular contribution vanishes, and the
inverse of the radial 2x2 block is written using its Gram determinant.
-/
noncomputable def extrinsicCurvature3DTrace
    (a : ℝ → ℝ) (t u r : ℝ) : ℝ :=
  ((u ^ 2 + heightR (a t) u r ^ 2) *
      extrinsicCurvature3DUU a t u r
    - 2 * heightU (a t) u r * heightR (a t) u r *
      extrinsicCurvature3DUR a t u r
    + (heightU (a t) u r ^ 2 - 1) *
      extrinsicCurvature3DRR a t u r) /
    radialGramDeterminant (a t) u r



/-! ## The fixed-domain volume transition along proper time

The following definitions evaluate the already established three-dimensional
two-branch volume on each time slice. The coordinate chart remains
u > 1, r > 0 for every time; only the geometric parameter a(t) changes.
-/

/-- The two-branch supercritical radial volume of the time-t spatial slice
on the common fixed chart u > 1, r > 0. -/
noncomputable def timeDependentTwoBranchSpatialVolumeENN
    (a : ℝ → ℝ) (t : ℝ) : ENNReal :=
  twoBranchSupercriticalCommonDomainTotalVolumeENN (a t) 2

/-- At every time for which a(t) > 1, the full two-branch radial spatial
volume is infinite on the same fixed coordinate chart. -/
theorem timeDependentTwoBranchSpatialVolumeENN_eq_top
    {a : ℝ → ℝ} {t : ℝ} (ha : 1 < a t) :
    timeDependentTwoBranchSpatialVolumeENN a t = ⊤ := by
  exact twoBranchSupercriticalCommonDomainTotalVolumeENN_eq_top
    ha (by norm_num)

/-- At a critical time with a(t) = 1, the three-dimensional spatial density
is exactly the n = 2 critical density already proved integrable. -/
theorem timeDependentSpatialVolumeDensity3D_at_critical
    {a : ℝ → ℝ} {t u r : ℝ} (ha : a t = 1) :
    timeDependentSpatialVolumeDensity3D a t u r =
      criticalOriginalVolumeDensity 2 u r := by
  unfold timeDependentSpatialVolumeDensity3D
  rw [ha]
  exact spatialVolumeDensity3D_eq_critical u r

/-- At any time with a(t) > 1, the physical n = 2 radial density is exactly
the supercritical three-dimensional induced-volume density. -/
theorem timeDependentSpatialVolumeDensity3D_supercritical
    (a : ℝ → ℝ) (t u r : ℝ) :
    timeDependentSpatialVolumeDensity3D a t u r =
      supercriticalVolumeDensity (a t) 2 u r := by
  unfold timeDependentSpatialVolumeDensity3D
  exact spatialVolumeDensity3D_eq_supercritical (a t) u r

/-- The critical two-branch radial volume is finite and strictly positive.
It is the volume at any critical epoch a(t) = 1, before the fixed angular
factor 2*pi is included. -/
theorem criticalTwoBranchSpatialRadialVolume3D_pos :
    0 < twoBranchCriticalTotalVolume 2 := by
  exact twoBranchCriticalTotalVolume_pos (by norm_num)


/-- If the model parameter is strictly increasing and equals one at a
critical epoch t₀, then every later time has infinite two-branch spatial
volume on the same fixed coordinate chart. No change of integration domain
is involved in this temporal jump. -/
theorem timeDependentTwoBranchSpatialVolumeENN_after_critical_epoch
    {a : ℝ → ℝ} {t₀ t : ℝ}
    (ha : StrictMono a) (hcritical : a t₀ = 1) (ht : t₀ < t) :
    timeDependentTwoBranchSpatialVolumeENN a t = ⊤ := by
  apply timeDependentTwoBranchSpatialVolumeENN_eq_top
  have hlt : a t₀ < a t := ha ht
  rw [hcritical] at hlt
  exact hlt

/-- The temporal finite-to-infinite transition, conditional only on a
strictly increasing parameter history crossing a(t₀) = 1: the critical
three-dimensional density is the already-integrable critical density,
the critical two-branch radial volume is strictly positive, and every
later slice has infinite two-branch volume on the fixed common chart. -/
theorem timeDependentCriticalToSupercriticalVolumeJump
    {a : ℝ → ℝ} {t₀ t u r : ℝ}
    (ha : StrictMono a) (hcritical : a t₀ = 1) (ht : t₀ < t) :
    timeDependentSpatialVolumeDensity3D a t₀ u r =
        criticalOriginalVolumeDensity 2 u r
      ∧ 0 < twoBranchCriticalTotalVolume 2
      ∧ timeDependentTwoBranchSpatialVolumeENN a t = ⊤ := by
  refine ⟨timeDependentSpatialVolumeDensity3D_at_critical hcritical, ?_, ?_⟩
  · exact criticalTwoBranchSpatialRadialVolume3D_pos
  · exact timeDependentTwoBranchSpatialVolumeENN_after_critical_epoch ha hcritical ht




/-! ## The unit normal of the embedded three-dimensional spatial slice

This is the timelike unit normal to the n = 2 spatial hypersurface in
flat 3+1-dimensional Minkowski space. It is not the ADM unit normal to a
constant-time slice of the evolving four-dimensional spacetime.
We write its spatial components in the rotationally symmetric radial basis.
-/

/-- Time component of the unit Minkowski normal to the spatial embedding. -/
noncomputable def spatialEmbeddingNormalTime (a u r : ℝ) : ℝ :=
  (u * heightU a u r * Real.cosh r -
    heightR a u r * Real.sinh r) /
    Real.sqrt (radialGramDeterminant a u r)

/-- Radial spatial component of the unit Minkowski normal. -/
noncomputable def spatialEmbeddingNormalRadial (a u r : ℝ) : ℝ :=
  (u * heightU a u r * Real.sinh r -
    heightR a u r * Real.cosh r) /
    Real.sqrt (radialGramDeterminant a u r)

/-- Final-coordinate component of the unit Minkowski normal. -/
noncomputable def spatialEmbeddingNormalHeight (a u r : ℝ) : ℝ :=
  u / Real.sqrt (radialGramDeterminant a u r)

/-- The normal has Minkowski norm -1 on every admissible interior point. -/
theorem spatialEmbeddingNormal_minkowskiNorm_eq_neg_one
    {a u r : ℝ} (ha : 1 ≤ a) (hu : 0 < u)
    (hdom : 1 < a * u ^ 2) :
    -(spatialEmbeddingNormalTime a u r) ^ 2
      + (spatialEmbeddingNormalRadial a u r) ^ 2
      + (spatialEmbeddingNormalHeight a u r) ^ 2 = -1 := by
  have hdet : 0 < radialGramDeterminant a u r :=
    radialGramDeterminant_pos ha hu hdom
  have hsqrt : 0 < Real.sqrt (radialGramDeterminant a u r) :=
    Real.sqrt_pos.2 hdet
  have hsqrtSq :
      Real.sqrt (radialGramDeterminant a u r) ^ 2 =
        radialGramDeterminant a u r :=
    Real.sq_sqrt (le_of_lt hdet)
  have hdiff :
      (u * heightU a u r * Real.cosh r -
        heightR a u r * Real.sinh r) ^ 2
      - (u * heightU a u r * Real.sinh r -
        heightR a u r * Real.cosh r) ^ 2
      = (u * heightU a u r) ^ 2 - heightR a u r ^ 2 := by
    calc
      _ = ((u * heightU a u r) ^ 2 - heightR a u r ^ 2) *
          (Real.cosh r ^ 2 - Real.sinh r ^ 2) := by ring
      _ = (u * heightU a u r) ^ 2 - heightR a u r ^ 2 := by
        rw [Real.cosh_sq_sub_sinh_sq]
        ring
  have hnum :
      -(u * heightU a u r * Real.cosh r -
          heightR a u r * Real.sinh r) ^ 2
        + (u * heightU a u r * Real.sinh r -
          heightR a u r * Real.cosh r) ^ 2
        + u ^ 2 = -radialGramDeterminant a u r := by
    unfold radialGramDeterminant
    nlinarith [hdiff]
  unfold spatialEmbeddingNormalTime spatialEmbeddingNormalRadial
    spatialEmbeddingNormalHeight
  field_simp [ne_of_gt hsqrt]
  rw [hsqrtSq]
  nlinarith [hnum]

/-- The spatial unit normal is orthogonal to the meridian tangent. -/
theorem spatialEmbeddingNormal_orthogonal_meridian
    {a u r : ℝ} (ha : 1 ≤ a) (hu : 0 < u)
    (hdom : 1 < a * u ^ 2) :
    -spatialEmbeddingNormalTime a u r * Real.cosh r
      + spatialEmbeddingNormalRadial a u r * Real.sinh r
      + spatialEmbeddingNormalHeight a u r * heightU a u r = 0 := by
  have hdet : 0 < radialGramDeterminant a u r :=
    radialGramDeterminant_pos ha hu hdom
  have hsqrt : 0 < Real.sqrt (radialGramDeterminant a u r) :=
    Real.sqrt_pos.2 hdet
  unfold spatialEmbeddingNormalTime spatialEmbeddingNormalRadial
    spatialEmbeddingNormalHeight
  field_simp [ne_of_gt hsqrt]
  have hcosh :
      Real.cosh r ^ 2 - Real.sinh r ^ 2 = 1 :=
    Real.cosh_sq_sub_sinh_sq r
  ring_nf
  have hscaled := congrArg
    (fun z : ℝ => u * heightU a u r * z) hcosh
  nlinarith [hscaled]

/-- The spatial unit normal is orthogonal to the hyperbolic radial tangent. -/
theorem spatialEmbeddingNormal_orthogonal_radial
    {a u r : ℝ} (ha : 1 ≤ a) (hu : 0 < u)
    (hdom : 1 < a * u ^ 2) :
    -spatialEmbeddingNormalTime a u r * (u * Real.sinh r)
      + spatialEmbeddingNormalRadial a u r * (u * Real.cosh r)
      + spatialEmbeddingNormalHeight a u r * heightR a u r = 0 := by
  have hdet : 0 < radialGramDeterminant a u r :=
    radialGramDeterminant_pos ha hu hdom
  have hsqrt : 0 < Real.sqrt (radialGramDeterminant a u r) :=
    Real.sqrt_pos.2 hdet
  unfold spatialEmbeddingNormalTime spatialEmbeddingNormalRadial
    spatialEmbeddingNormalHeight
  field_simp [ne_of_gt hsqrt]
  have hcosh :
      Real.cosh r ^ 2 - Real.sinh r ^ 2 = 1 :=
    Real.cosh_sq_sub_sinh_sq r
  ring_nf
  have hscaled := congrArg
    (fun z : ℝ => u * heightR a u r * z) hcosh
  nlinarith [hscaled]



/-! ## The explicit n = 2 spatial immersion in 3+1 Minkowski coordinates

For the positive branch the three-dimensional spatial embedding is
(T,X,Y,Z) = (u cosh r, u sinh r cos(theta),
u sinh r sin(theta), F_a(u,r)).
The following tangent vectors are its coordinate derivatives.
-/

/-- The positive-branch spatial immersion in four Minkowski coordinates. -/
noncomputable def spatialImmersion3D (a u r theta : ℝ) :
    ℝ × (ℝ × (ℝ × ℝ)) :=
  (u * Real.cosh r,
    (u * Real.sinh r * Real.cos theta,
      (u * Real.sinh r * Real.sin theta, surfaceHeight a u r)))

/-- Minkowski inner product on four-coordinate vectors, with signature
(-,+,+,+). -/
def minkowskiInnerProduct3D
    (v w : ℝ × (ℝ × (ℝ × ℝ))) : ℝ :=
  -v.1 * w.1 + v.2.1 * w.2.1
    + v.2.2.1 * w.2.2.1 + v.2.2.2 * w.2.2.2

/-- Coordinate tangent in the meridian-u direction. -/
noncomputable def spatialImmersionTangentU3D
    (a u r theta : ℝ) : ℝ × (ℝ × (ℝ × ℝ)) :=
  (Real.cosh r,
    (Real.sinh r * Real.cos theta,
      (Real.sinh r * Real.sin theta, heightU a u r)))

/-- Coordinate tangent in the hyperbolic-r direction. -/
noncomputable def spatialImmersionTangentR3D
    (a u r theta : ℝ) : ℝ × (ℝ × (ℝ × ℝ)) :=
  (u * Real.sinh r,
    (u * Real.cosh r * Real.cos theta,
      (u * Real.cosh r * Real.sin theta, heightR a u r)))

/-- Coordinate tangent in the angular direction. -/
noncomputable def spatialImmersionTangentTheta3D
    (u r theta : ℝ) : ℝ × (ℝ × (ℝ × ℝ)) :=
  (0,
    (-u * Real.sinh r * Real.sin theta,
      (u * Real.sinh r * Real.cos theta, 0)))

/-- The u-coordinate derivative of the full spatial immersion. -/
theorem spatialImmersion3D_hasDerivAt_u
    {a u r theta : ℝ} (ha : 0 < a) (hu : 0 < u)
    (hdom : 1 < a * u ^ 2) :
    HasDerivAt (fun v : ℝ => spatialImmersion3D a v r theta)
      (spatialImmersionTangentU3D a u r theta) u := by
  have hT : HasDerivAt (fun v : ℝ => v * Real.cosh r)
      (Real.cosh r) u := by
    simpa using (hasDerivAt_id u).mul_const (Real.cosh r)
  have hX : HasDerivAt
      (fun v : ℝ => (v * Real.sinh r) * Real.cos theta)
      (Real.sinh r * Real.cos theta) u := by
    convert ((hasDerivAt_id u).mul_const (Real.sinh r)).mul_const
      (Real.cos theta) using 1
    · ext v
      simp only [id_eq]
    · ring
  have hY : HasDerivAt
      (fun v : ℝ => (v * Real.sinh r) * Real.sin theta)
      (Real.sinh r * Real.sin theta) u := by
    convert ((hasDerivAt_id u).mul_const (Real.sinh r)).mul_const
      (Real.sin theta) using 1
    · ext v
      simp only [id_eq]
    · ring
  have hZ := surfaceHeight_hasDerivAt_u
    (a := a) (u := u) (r := r) ha hu hdom
  change HasDerivAt
    (fun v : ℝ => (v * Real.cosh r,
      ((v * Real.sinh r) * Real.cos theta,
        ((v * Real.sinh r) * Real.sin theta, surfaceHeight a v r))))
    (spatialImmersionTangentU3D a u r theta) u
  exact hT.prodMk (hX.prodMk (hY.prodMk hZ))

/-- The r-coordinate derivative of the full spatial immersion. -/
theorem spatialImmersion3D_hasDerivAt_r
    {a u r theta : ℝ} :
    HasDerivAt (fun v : ℝ => spatialImmersion3D a u v theta)
      (spatialImmersionTangentR3D a u r theta) r := by
  have hT : HasDerivAt (fun v : ℝ => u * Real.cosh v)
      (u * Real.sinh r) r :=
    (Real.hasDerivAt_cosh r).const_mul u
  have hX : HasDerivAt
      (fun v : ℝ => (u * Real.sinh v) * Real.cos theta)
      (u * Real.cosh r * Real.cos theta) r := by
    simpa using ((Real.hasDerivAt_sinh r).const_mul u).mul_const
      (Real.cos theta)
  have hY : HasDerivAt
      (fun v : ℝ => (u * Real.sinh v) * Real.sin theta)
      (u * Real.cosh r * Real.sin theta) r := by
    simpa using ((Real.hasDerivAt_sinh r).const_mul u).mul_const
      (Real.sin theta)
  have hZ := surfaceHeight_hasDerivAt_r
    (a := a) (u := u) (r := r)
  change HasDerivAt
    (fun v : ℝ => (u * Real.cosh v,
      ((u * Real.sinh v) * Real.cos theta,
        ((u * Real.sinh v) * Real.sin theta, surfaceHeight a u v))))
    (spatialImmersionTangentR3D a u r theta) r
  exact hT.prodMk (hX.prodMk (hY.prodMk hZ))

/-- The theta-coordinate derivative of the full spatial immersion. -/
theorem spatialImmersion3D_hasDerivAt_theta
    (a u r theta : ℝ) :
    HasDerivAt (fun v : ℝ => spatialImmersion3D a u r v)
      (spatialImmersionTangentTheta3D u r theta) theta := by
  have hT : HasDerivAt (fun _v : ℝ => u * Real.cosh r) 0 theta :=
    hasDerivAt_const theta _
  have hX : HasDerivAt
      (fun v : ℝ => u * Real.sinh r * Real.cos v)
      (-u * Real.sinh r * Real.sin theta) theta := by
    convert (Real.hasDerivAt_cos theta).const_mul
      (u * Real.sinh r) using 1 <;> ring
  have hY : HasDerivAt
      (fun v : ℝ => u * Real.sinh r * Real.sin v)
      (u * Real.sinh r * Real.cos theta) theta := by
    convert (Real.hasDerivAt_sin theta).const_mul
      (u * Real.sinh r) using 1 <;> ring
  have hZ : HasDerivAt (fun _v : ℝ => surfaceHeight a u r) 0 theta :=
    hasDerivAt_const theta _
  change HasDerivAt
    (fun v : ℝ => (u * Real.cosh r,
      (u * Real.sinh r * Real.cos v,
        (u * Real.sinh r * Real.sin v, surfaceHeight a u r))))
    (spatialImmersionTangentTheta3D u r theta) theta
  exact hT.prodMk (hX.prodMk (hY.prodMk hZ))

/-- The unit timelike normal in Cartesian Minkowski coordinates. -/
noncomputable def spatialEmbeddingUnitNormal3D
    (a u r theta : ℝ) : ℝ × (ℝ × (ℝ × ℝ)) :=
  (spatialEmbeddingNormalTime a u r,
    (spatialEmbeddingNormalRadial a u r * Real.cos theta,
      (spatialEmbeddingNormalRadial a u r * Real.sin theta,
        spatialEmbeddingNormalHeight a u r)))

/-! ## ADM decomposition of the moving Minkowski embedding

When the deformation parameter varies with time, the time tangent of the
full 3D immersion is generally not the unit normal to a spatial slice.
Its normal and tangential projections determine the signed lapse and shift.
The decomposition below is derived in the ambient Minkowski coordinates;
it is separate from the synchronous metric ansatz introduced earlier.
-/

/-- Pure-height ambient velocity with final-coordinate speed v. -/
noncomputable def spatialEmbeddingTimeVelocity3D (v : ℝ) :
    ℝ × (ℝ × (ℝ × ℝ)) :=
  (0, (0, (0, v)))

/-- The full spatial immersion evaluated along a parameter history a(t). -/
noncomputable def movingSpatialImmersion3D
    (a : ℝ → ℝ) (t u r theta : ℝ) :
    ℝ × (ℝ × (ℝ × ℝ)) :=
  spatialImmersion3D (a t) u r theta

/-- If the height along a parameter history has time derivative v, then
the full four-coordinate moving immersion has precisely the pure-height
ambient velocity used in the ADM decomposition. -/
theorem movingSpatialImmersion3D_hasDerivAt
    {a : ℝ → ℝ} {t u r theta v : ℝ}
    (hF : HasDerivAt
      (fun s : ℝ => surfaceHeight (a s) u r) v t) :
    HasDerivAt
      (fun s : ℝ => movingSpatialImmersion3D a s u r theta)
      (spatialEmbeddingTimeVelocity3D v) t := by
  change HasDerivAt
    (fun s : ℝ =>
      (u * Real.cosh r,
        (u * Real.sinh r * Real.cos theta,
          (u * Real.sinh r * Real.sin theta,
            surfaceHeight (a s) u r))))
    (0, (0, (0, v))) t
  exact (hasDerivAt_const t _).prodMk
    ((hasDerivAt_const t _).prodMk ((hasDerivAt_const t _).prodMk hF))

/-- Signed lapse coefficient for the moving embedding, with the chosen
orientation of the timelike spatial unit normal. -/
noncomputable def spatialEmbeddingSignedLapse3D
    (a u r v : ℝ) : ℝ :=
  -v * spatialEmbeddingNormalHeight a u r

/-- Contravariant u-shift induced by the moving embedding. -/
noncomputable def spatialEmbeddingShiftU3D
    (a u r v : ℝ) : ℝ :=
  v * u ^ 2 * heightU a u r / radialGramDeterminant a u r

/-- Contravariant hyperbolic-r shift induced by the moving embedding. -/
noncomputable def spatialEmbeddingShiftR3D
    (a u r v : ℝ) : ℝ :=
  -(v * heightR a u r) / radialGramDeterminant a u r

/-- The angular shift vanishes by rotational symmetry. -/
def spatialEmbeddingShiftTheta3D : ℝ := 0

/-- The time tangent of the moving spatial embedding is the sum of its
normal lapse part and its two radial tangential shift parts. -/
theorem spatialEmbeddingTimeVelocity3D_eq_ADM_decomposition
    {a u r theta v : ℝ} (ha : 1 ≤ a) (hu : 0 < u)
    (hdom : 1 < a * u ^ 2) :
    spatialEmbeddingTimeVelocity3D v =
      spatialEmbeddingSignedLapse3D a u r v •
          spatialEmbeddingUnitNormal3D a u r theta
        + spatialEmbeddingShiftU3D a u r v •
          spatialImmersionTangentU3D a u r theta
        + spatialEmbeddingShiftR3D a u r v •
          spatialImmersionTangentR3D a u r theta := by
  have hDpos : 0 < radialGramDeterminant a u r :=
    radialGramDeterminant_pos ha hu hdom
  have hrootPos : 0 < Real.sqrt (radialGramDeterminant a u r) :=
    Real.sqrt_pos.2 hDpos
  have hrootSq :
      Real.sqrt (radialGramDeterminant a u r) ^ 2 =
        radialGramDeterminant a u r :=
    Real.sq_sqrt (le_of_lt hDpos)
  ext <;>
    simp [spatialEmbeddingTimeVelocity3D,
      spatialEmbeddingSignedLapse3D,
      spatialEmbeddingShiftU3D,
      spatialEmbeddingShiftR3D,
      spatialEmbeddingUnitNormal3D,
      spatialEmbeddingNormalTime,
      spatialEmbeddingNormalRadial,
      spatialEmbeddingNormalHeight,
      spatialImmersionTangentU3D,
      spatialImmersionTangentR3D]
  all_goals
    field_simp [ne_of_gt hDpos, ne_of_gt hrootPos]
    rw [hrootSq]
    unfold radialGramDeterminant
    ring


/-- The explicit immersion induces h_uu = F_u^2 - 1. -/
theorem spatialImmersionMetric_uu
    (a u r theta : ℝ) :
    minkowskiInnerProduct3D
      (spatialImmersionTangentU3D a u r theta)
      (spatialImmersionTangentU3D a u r theta)
      = heightU a u r ^ 2 - 1 := by
  have htrig : Real.cos theta ^ 2 + Real.sin theta ^ 2 = 1 := by
    nlinarith [Real.sin_sq_add_cos_sq theta]
  have hhyper : Real.cosh r ^ 2 - Real.sinh r ^ 2 = 1 :=
    Real.cosh_sq_sub_sinh_sq r
  unfold minkowskiInnerProduct3D spatialImmersionTangentU3D
  calc
    _ = -(Real.cosh r) ^ 2
        + (Real.sinh r) ^ 2 *
            (Real.cos theta ^ 2 + Real.sin theta ^ 2)
        + heightU a u r ^ 2 := by ring
    _ = heightU a u r ^ 2 - 1 := by
      rw [htrig]
      nlinarith [hhyper]

/-- The explicit immersion induces h_ur = F_u F_r. -/
theorem spatialImmersionMetric_ur
    (a u r theta : ℝ) :
    minkowskiInnerProduct3D
      (spatialImmersionTangentU3D a u r theta)
      (spatialImmersionTangentR3D a u r theta)
      = heightU a u r * heightR a u r := by
  have htrig : Real.cos theta ^ 2 + Real.sin theta ^ 2 = 1 := by
    nlinarith [Real.sin_sq_add_cos_sq theta]
  unfold minkowskiInnerProduct3D spatialImmersionTangentU3D
    spatialImmersionTangentR3D
  calc
    _ = u * Real.sinh r * Real.cosh r *
          (Real.cos theta ^ 2 + Real.sin theta ^ 2)
        - u * Real.cosh r * Real.sinh r
        + heightU a u r * heightR a u r := by ring
    _ = heightU a u r * heightR a u r := by
      rw [htrig]
      ring

/-- The explicit immersion induces h_rr = u^2 + F_r^2. -/
theorem spatialImmersionMetric_rr
    (a u r theta : ℝ) :
    minkowskiInnerProduct3D
      (spatialImmersionTangentR3D a u r theta)
      (spatialImmersionTangentR3D a u r theta)
      = u ^ 2 + heightR a u r ^ 2 := by
  have htrig : Real.cos theta ^ 2 + Real.sin theta ^ 2 = 1 := by
    nlinarith [Real.sin_sq_add_cos_sq theta]
  have hhyper : Real.cosh r ^ 2 - Real.sinh r ^ 2 = 1 :=
    Real.cosh_sq_sub_sinh_sq r
  unfold minkowskiInnerProduct3D spatialImmersionTangentR3D
  calc
    _ = -(u * Real.sinh r) ^ 2
        + (u * Real.cosh r) ^ 2 *
            (Real.cos theta ^ 2 + Real.sin theta ^ 2)
        + heightR a u r ^ 2 := by ring
    _ = u ^ 2 + heightR a u r ^ 2 := by
      rw [htrig]
      nlinarith [hhyper]

/-- The explicit immersion induces h_theta-theta = u^2 sinh(r)^2. -/
theorem spatialImmersionMetric_thetaTheta
    (u r theta : ℝ) :
    minkowskiInnerProduct3D
      (spatialImmersionTangentTheta3D u r theta)
      (spatialImmersionTangentTheta3D u r theta)
      = (u * Real.sinh r) ^ 2 := by
  have htrig : Real.sin theta ^ 2 + Real.cos theta ^ 2 = 1 := by
    nlinarith [Real.sin_sq_add_cos_sq theta]
  unfold minkowskiInnerProduct3D spatialImmersionTangentTheta3D
  calc
    _ = (u * Real.sinh r) ^ 2 *
          (Real.sin theta ^ 2 + Real.cos theta ^ 2) := by ring
    _ = (u * Real.sinh r) ^ 2 := by rw [htrig]; ring

/-- The u and r tangents are orthogonal to the angular tangent. -/
theorem spatialImmersionMetric_uTheta
    (a u r theta : ℝ) :
    minkowskiInnerProduct3D
      (spatialImmersionTangentU3D a u r theta)
      (spatialImmersionTangentTheta3D u r theta) = 0 := by
  unfold minkowskiInnerProduct3D spatialImmersionTangentU3D
    spatialImmersionTangentTheta3D
  ring

theorem spatialImmersionMetric_rTheta
    (a u r theta : ℝ) :
    minkowskiInnerProduct3D
      (spatialImmersionTangentR3D a u r theta)
      (spatialImmersionTangentTheta3D u r theta) = 0 := by
  unfold minkowskiInnerProduct3D spatialImmersionTangentR3D
    spatialImmersionTangentTheta3D
  ring

/-! ## Full spacetime metric induced by the moving embedding

The parameter-time direction moves only the final Minkowski coordinate.
Writing its speed as v = ∂_t F, its ambient tangent has norm v^2 and
cross terms v F_u and v F_r with the spatial tangents. The resulting
four-dimensional Gram metric is not the separately stipulated synchronous
metric: it has a nonzero shift and a generally non-unit lapse.
-/

/-- Ambient Minkowski norm of the moving time tangent. -/
theorem spatialEmbeddingTimeVelocity3D_norm (v : ℝ) :
    minkowskiInnerProduct3D
      (spatialEmbeddingTimeVelocity3D v)
      (spatialEmbeddingTimeVelocity3D v) = v ^ 2 := by
  simp [minkowskiInnerProduct3D, spatialEmbeddingTimeVelocity3D]
  ring

/-- Time-u cross component of the induced four-dimensional metric. -/
theorem spatialEmbeddingTimeVelocity3D_inner_tangentU
    (a u r theta v : ℝ) :
    minkowskiInnerProduct3D
      (spatialEmbeddingTimeVelocity3D v)
      (spatialImmersionTangentU3D a u r theta)
        = v * heightU a u r := by
  simp [minkowskiInnerProduct3D, spatialEmbeddingTimeVelocity3D,
    spatialImmersionTangentU3D]

/-- Time-r cross component of the induced four-dimensional metric. -/
theorem spatialEmbeddingTimeVelocity3D_inner_tangentR
    (a u r theta v : ℝ) :
    minkowskiInnerProduct3D
      (spatialEmbeddingTimeVelocity3D v)
      (spatialImmersionTangentR3D a u r theta)
        = v * heightR a u r := by
  simp [minkowskiInnerProduct3D, spatialEmbeddingTimeVelocity3D,
    spatialImmersionTangentR3D]

/-- The time tangent is orthogonal to the angular coordinate tangent. -/
theorem spatialEmbeddingTimeVelocity3D_inner_tangentTheta
    (u r theta v : ℝ) :
    minkowskiInnerProduct3D
      (spatialEmbeddingTimeVelocity3D v)
      (spatialImmersionTangentTheta3D u r theta) = 0 := by
  simp [minkowskiInnerProduct3D, spatialEmbeddingTimeVelocity3D,
    spatialImmersionTangentTheta3D]

/-- The full four-dimensional metric induced by sweeping the spatial
hypersurface through Minkowski space with final-coordinate speed v. -/
noncomputable def movingSpacetimeMetric3DQuadraticForm
    (a u r v dt du dr dtheta : ℝ) : ℝ :=
  v ^ 2 * dt ^ 2
    + 2 * v * heightU a u r * dt * du
    + 2 * v * heightR a u r * dt * dr
    + spatialMetric3DQuadraticForm a u r du dr dtheta

/-- The full induced spacetime quadratic form associated with an
actual parameter history a(t). Its speed is the time derivative of the
original Gaussian-tapered height, not an independent scale factor. -/
noncomputable def movingSpacetimeMetric3DQuadraticFormOfHistory
    (a : ℝ → ℝ) (t u r dt du dr dtheta : ℝ) : ℝ :=
  movingSpacetimeMetric3DQuadraticForm (a t) u r
    (deriv (fun s : ℝ => surfaceHeight (a s) u r) t)
    dt du dr dtheta

/-- Whenever the height along a(t) has derivative v, the history-based
metric is exactly the moving-embedding metric with that ambient speed. -/
theorem movingSpacetimeMetric3DQuadraticFormOfHistory_eq
    {a : ℝ → ℝ} {t u r v dt du dr dtheta : ℝ}
    (hF : HasDerivAt
      (fun s : ℝ => surfaceHeight (a s) u r) v t) :
    movingSpacetimeMetric3DQuadraticFormOfHistory
        a t u r dt du dr dtheta =
      movingSpacetimeMetric3DQuadraticForm
        (a t) u r v dt du dr dtheta := by
  simp [movingSpacetimeMetric3DQuadraticFormOfHistory, hF.deriv]

/-- Explicit determinant of the (t,u,r) principal block of the moving
four-dimensional metric. This is the standard symmetric 3-by-3
determinant expansion in the coordinate order (t,u,r). -/
noncomputable def movingSpacetimeMetric3DRadialDeterminant
    (a u r v : ℝ) : ℝ :=
  v ^ 2 *
      ((heightU a u r ^ 2 - 1) * (u ^ 2 + heightR a u r ^ 2)
        - (heightU a u r * heightR a u r) ^ 2)
    - (v * heightU a u r) ^ 2 * (u ^ 2 + heightR a u r ^ 2)
    + 2 * (v * heightU a u r) * (v * heightR a u r)
        * (heightU a u r * heightR a u r)
    - (v * heightR a u r) ^ 2 * (heightU a u r ^ 2 - 1)

/-- The radial (t,u,r) block determinant is independent of the height
profile and equals -v^2 u^2. -/
theorem movingSpacetimeMetric3DRadialDeterminant_eq
    (a u r v : ℝ) :
    movingSpacetimeMetric3DRadialDeterminant a u r v =
      -(v ^ 2 * u ^ 2) := by
  unfold movingSpacetimeMetric3DRadialDeterminant
  ring

/-- Determinant of the complete (t,u,r,theta) coordinate Gram matrix,
including the angular factor (u sinh r)^2. -/
noncomputable def movingSpacetimeMetric3DDeterminant
    (a u r v : ℝ) : ℝ :=
  movingSpacetimeMetric3DRadialDeterminant a u r v
    * (u * Real.sinh r) ^ 2

/-- The full determinant is also independent of the profile height. -/
theorem movingSpacetimeMetric3DDeterminant_eq
    (a u r v : ℝ) :
    movingSpacetimeMetric3DDeterminant a u r v =
      -(v ^ 2 * u ^ 4 * Real.sinh r ^ 2) := by
  rw [movingSpacetimeMetric3DDeterminant,
    movingSpacetimeMetric3DRadialDeterminant_eq]
  ring

/-- Away from the polar axis, a nonzero sweep speed makes the induced
four-dimensional metric nondegenerate with Lorentzian determinant sign. -/
theorem movingSpacetimeMetric3DDeterminant_neg
    {a u r v : ℝ} (hu : 0 < u) (hv : v ≠ 0)
    (hsinh : 0 < Real.sinh r) :
    movingSpacetimeMetric3DDeterminant a u r v < 0 := by
  rw [movingSpacetimeMetric3DDeterminant_eq]
  have hpositive : 0 < v ^ 2 * u ^ 4 * Real.sinh r ^ 2 := by
    positivity
  linarith

/-- The spatial unit normal is orthogonal to the full u-coordinate tangent. -/
theorem spatialEmbeddingNormal_orthogonal_tangentU3D
    {a u r theta : ℝ} (ha : 1 ≤ a) (hu : 0 < u)
    (hdom : 1 < a * u ^ 2) :
    minkowskiInnerProduct3D (spatialEmbeddingUnitNormal3D a u r theta)
      (spatialImmersionTangentU3D a u r theta) = 0 := by
  have htrig : Real.cos theta ^ 2 + Real.sin theta ^ 2 = 1 := by
    nlinarith [Real.sin_sq_add_cos_sq theta]
  unfold minkowskiInnerProduct3D spatialEmbeddingUnitNormal3D
    spatialImmersionTangentU3D
  calc
    _ = -spatialEmbeddingNormalTime a u r * Real.cosh r
        + spatialEmbeddingNormalRadial a u r * Real.sinh r *
          (Real.cos theta ^ 2 + Real.sin theta ^ 2)
        + spatialEmbeddingNormalHeight a u r * heightU a u r := by ring
    _ = -spatialEmbeddingNormalTime a u r * Real.cosh r
        + spatialEmbeddingNormalRadial a u r * Real.sinh r
        + spatialEmbeddingNormalHeight a u r * heightU a u r := by
          rw [htrig]
          ring
    _ = 0 := spatialEmbeddingNormal_orthogonal_meridian ha hu hdom

/-- The spatial unit normal is orthogonal to the full r-coordinate tangent. -/
theorem spatialEmbeddingNormal_orthogonal_tangentR3D
    {a u r theta : ℝ} (ha : 1 ≤ a) (hu : 0 < u)
    (hdom : 1 < a * u ^ 2) :
    minkowskiInnerProduct3D (spatialEmbeddingUnitNormal3D a u r theta)
      (spatialImmersionTangentR3D a u r theta) = 0 := by
  have htrig : Real.cos theta ^ 2 + Real.sin theta ^ 2 = 1 := by
    nlinarith [Real.sin_sq_add_cos_sq theta]
  unfold minkowskiInnerProduct3D spatialEmbeddingUnitNormal3D
    spatialImmersionTangentR3D
  calc
    _ = -spatialEmbeddingNormalTime a u r * (u * Real.sinh r)
        + spatialEmbeddingNormalRadial a u r * (u * Real.cosh r) *
          (Real.cos theta ^ 2 + Real.sin theta ^ 2)
        + spatialEmbeddingNormalHeight a u r * heightR a u r := by ring
    _ = -spatialEmbeddingNormalTime a u r * (u * Real.sinh r)
        + spatialEmbeddingNormalRadial a u r * (u * Real.cosh r)
        + spatialEmbeddingNormalHeight a u r * heightR a u r := by
          rw [htrig]
          ring
    _ = 0 := spatialEmbeddingNormal_orthogonal_radial ha hu hdom

/-- The spatial unit normal is orthogonal to the angular tangent. -/
theorem spatialEmbeddingNormal_orthogonal_tangentTheta3D
    (a u r theta : ℝ) :
    minkowskiInnerProduct3D (spatialEmbeddingUnitNormal3D a u r theta)
      (spatialImmersionTangentTheta3D u r theta) = 0 := by
  unfold minkowskiInnerProduct3D spatialEmbeddingUnitNormal3D
    spatialImmersionTangentTheta3D
  ring



/-! ## The reflected negative-Z branch in physical 3+1 dimensions

We now build the negative branch as a genuine three-dimensional spatial
immersion in the four-dimensional Minkowski coordinate system. Its first
three ambient coordinates are unchanged; only the final spatial height is
reflected. The coordinate tangent vectors and metric comparison below keep
the two branches explicit.
-/

/-- The reflected n = 2 spatial immersion in four Minkowski coordinates. -/
noncomputable def reflectedSpatialImmersion3D
    (a u r theta : ℝ) : ℝ × (ℝ × (ℝ × ℝ)) :=
  (u * Real.cosh r,
    (u * Real.sinh r * Real.cos theta,
      (u * Real.sinh r * Real.sin theta, reflectedSurfaceHeight a u r)))

/-- Meridian tangent to the reflected three-dimensional immersion. -/
noncomputable def reflectedSpatialImmersionTangentU3D
    (a u r theta : ℝ) : ℝ × (ℝ × (ℝ × ℝ)) :=
  (Real.cosh r,
    (Real.sinh r * Real.cos theta,
      (Real.sinh r * Real.sin theta, -heightU a u r)))

/-- Hyperbolic radial tangent to the reflected three-dimensional immersion. -/
noncomputable def reflectedSpatialImmersionTangentR3D
    (a u r theta : ℝ) : ℝ × (ℝ × (ℝ × ℝ)) :=
  (u * Real.sinh r,
    (u * Real.cosh r * Real.cos theta,
      (u * Real.cosh r * Real.sin theta, -heightR a u r)))

/-- Angular tangent is the same on both reflected branches. -/
noncomputable def reflectedSpatialImmersionTangentTheta3D
    (u r theta : ℝ) : ℝ × (ℝ × (ℝ × ℝ)) :=
  spatialImmersionTangentTheta3D u r theta

/-- Meridian derivative of the reflected spatial immersion. -/
theorem reflectedSpatialImmersion3D_hasDerivAt_u
    {a u r theta : ℝ} (ha : 0 < a) (hu : 0 < u)
    (hdom : 1 < a * u ^ 2) :
    HasDerivAt (fun v : ℝ => reflectedSpatialImmersion3D a v r theta)
      (reflectedSpatialImmersionTangentU3D a u r theta) u := by
  have hT : HasDerivAt (fun v : ℝ => v * Real.cosh r)
      (Real.cosh r) u := by
    simpa using (hasDerivAt_id u).mul_const (Real.cosh r)
  have hX : HasDerivAt
      (fun v : ℝ => (v * Real.sinh r) * Real.cos theta)
      (Real.sinh r * Real.cos theta) u := by
    convert ((hasDerivAt_id u).mul_const (Real.sinh r)).mul_const
      (Real.cos theta) using 1
    · ext v
      simp only [id_eq]
    · ring
  have hY : HasDerivAt
      (fun v : ℝ => (v * Real.sinh r) * Real.sin theta)
      (Real.sinh r * Real.sin theta) u := by
    convert ((hasDerivAt_id u).mul_const (Real.sinh r)).mul_const
      (Real.sin theta) using 1
    · ext v
      simp only [id_eq]
    · ring
  have hZ := reflectedSurfaceHeight_hasDerivAt_u
    (a := a) (u := u) (r := r) ha hu hdom
  change HasDerivAt
    (fun v : ℝ => (v * Real.cosh r,
      ((v * Real.sinh r) * Real.cos theta,
        ((v * Real.sinh r) * Real.sin theta,
          reflectedSurfaceHeight a v r))))
    (reflectedSpatialImmersionTangentU3D a u r theta) u
  exact hT.prodMk (hX.prodMk (hY.prodMk hZ))

/-- Hyperbolic-r derivative of the reflected spatial immersion. -/
theorem reflectedSpatialImmersion3D_hasDerivAt_r
    {a u r theta : ℝ} :
    HasDerivAt (fun v : ℝ => reflectedSpatialImmersion3D a u v theta)
      (reflectedSpatialImmersionTangentR3D a u r theta) r := by
  have hT : HasDerivAt (fun v : ℝ => u * Real.cosh v)
      (u * Real.sinh r) r :=
    (Real.hasDerivAt_cosh r).const_mul u
  have hX : HasDerivAt
      (fun v : ℝ => (u * Real.sinh v) * Real.cos theta)
      (u * Real.cosh r * Real.cos theta) r := by
    simpa using ((Real.hasDerivAt_sinh r).const_mul u).mul_const
      (Real.cos theta)
  have hY : HasDerivAt
      (fun v : ℝ => (u * Real.sinh v) * Real.sin theta)
      (u * Real.cosh r * Real.sin theta) r := by
    simpa using ((Real.hasDerivAt_sinh r).const_mul u).mul_const
      (Real.sin theta)
  have hZ := reflectedSurfaceHeight_hasDerivAt_r
    (a := a) (u := u) (r := r)
  change HasDerivAt
    (fun v : ℝ => (u * Real.cosh v,
      ((u * Real.sinh v) * Real.cos theta,
        ((u * Real.sinh v) * Real.sin theta,
          reflectedSurfaceHeight a u v))))
    (reflectedSpatialImmersionTangentR3D a u r theta) r
  exact hT.prodMk (hX.prodMk (hY.prodMk hZ))

/-- Angular derivative of the reflected spatial immersion. -/
theorem reflectedSpatialImmersion3D_hasDerivAt_theta
    (a u r theta : ℝ) :
    HasDerivAt (fun v : ℝ => reflectedSpatialImmersion3D a u r v)
      (reflectedSpatialImmersionTangentTheta3D u r theta) theta := by
  have hT : HasDerivAt (fun _v : ℝ => u * Real.cosh r) 0 theta :=
    hasDerivAt_const theta _
  have hX : HasDerivAt
      (fun v : ℝ => u * Real.sinh r * Real.cos v)
      (-u * Real.sinh r * Real.sin theta) theta := by
    convert (Real.hasDerivAt_cos theta).const_mul
      (u * Real.sinh r) using 1 <;> ring
  have hY : HasDerivAt
      (fun v : ℝ => u * Real.sinh r * Real.sin v)
      (u * Real.sinh r * Real.cos theta) theta := by
    convert (Real.hasDerivAt_sin theta).const_mul
      (u * Real.sinh r) using 1 <;> ring
  have hZ : HasDerivAt
      (fun _v : ℝ => reflectedSurfaceHeight a u r) 0 theta :=
    hasDerivAt_const theta _
  change HasDerivAt
    (fun v : ℝ => (u * Real.cosh r,
      (u * Real.sinh r * Real.cos v,
        (u * Real.sinh r * Real.sin v, reflectedSurfaceHeight a u r))))
    (reflectedSpatialImmersionTangentTheta3D u r theta) theta
  exact hT.prodMk (hX.prodMk (hY.prodMk hZ))

/-- Reflection of the final spatial coordinate leaves the meridian
metric coefficient unchanged. -/
theorem reflectedSpatialImmersionMetric_uu_eq
    (a u r theta : ℝ) :
    minkowskiInnerProduct3D
      (reflectedSpatialImmersionTangentU3D a u r theta)
      (reflectedSpatialImmersionTangentU3D a u r theta) =
    minkowskiInnerProduct3D
      (spatialImmersionTangentU3D a u r theta)
      (spatialImmersionTangentU3D a u r theta) := by
  unfold minkowskiInnerProduct3D reflectedSpatialImmersionTangentU3D
    spatialImmersionTangentU3D
  ring

/-- Reflection of the final spatial coordinate leaves the u-r metric
coefficient unchanged. -/
theorem reflectedSpatialImmersionMetric_ur_eq
    (a u r theta : ℝ) :
    minkowskiInnerProduct3D
      (reflectedSpatialImmersionTangentU3D a u r theta)
      (reflectedSpatialImmersionTangentR3D a u r theta) =
    minkowskiInnerProduct3D
      (spatialImmersionTangentU3D a u r theta)
      (spatialImmersionTangentR3D a u r theta) := by
  unfold minkowskiInnerProduct3D reflectedSpatialImmersionTangentU3D
    reflectedSpatialImmersionTangentR3D spatialImmersionTangentU3D
    spatialImmersionTangentR3D
  ring

/-- Reflection of the final spatial coordinate leaves the radial metric
coefficient unchanged. -/
theorem reflectedSpatialImmersionMetric_rr_eq
    (a u r theta : ℝ) :
    minkowskiInnerProduct3D
      (reflectedSpatialImmersionTangentR3D a u r theta)
      (reflectedSpatialImmersionTangentR3D a u r theta) =
    minkowskiInnerProduct3D
      (spatialImmersionTangentR3D a u r theta)
      (spatialImmersionTangentR3D a u r theta) := by
  unfold minkowskiInnerProduct3D reflectedSpatialImmersionTangentR3D
    spatialImmersionTangentR3D
  ring

/-- The angular metric coefficient is identical on the two branches. -/
theorem reflectedSpatialImmersionMetric_thetaTheta_eq
    (u r theta : ℝ) :
    minkowskiInnerProduct3D
      (reflectedSpatialImmersionTangentTheta3D u r theta)
      (reflectedSpatialImmersionTangentTheta3D u r theta) =
    minkowskiInnerProduct3D
      (spatialImmersionTangentTheta3D u r theta)
      (spatialImmersionTangentTheta3D u r theta) := by
  rfl

/-- The mixed angular metric components vanish on the reflected branch. -/
theorem reflectedSpatialImmersionMetric_uTheta_eq_zero
    (a u r theta : ℝ) :
    minkowskiInnerProduct3D
      (reflectedSpatialImmersionTangentU3D a u r theta)
      (reflectedSpatialImmersionTangentTheta3D u r theta) = 0 := by
  unfold minkowskiInnerProduct3D reflectedSpatialImmersionTangentU3D
    reflectedSpatialImmersionTangentTheta3D spatialImmersionTangentTheta3D
  ring

theorem reflectedSpatialImmersionMetric_rTheta_eq_zero
    (a u r theta : ℝ) :
    minkowskiInnerProduct3D
      (reflectedSpatialImmersionTangentR3D a u r theta)
      (reflectedSpatialImmersionTangentTheta3D u r theta) = 0 := by
  unfold minkowskiInnerProduct3D reflectedSpatialImmersionTangentR3D
    reflectedSpatialImmersionTangentTheta3D spatialImmersionTangentTheta3D
  ring

/-- Cartesian representation of the reflected branch's timelike unit
normal. Its final spatial component changes sign under Z reflection. -/
noncomputable def reflectedSpatialEmbeddingUnitNormal3D
    (a u r theta : ℝ) : ℝ × (ℝ × (ℝ × ℝ)) :=
  (spatialEmbeddingNormalTime a u r,
    (spatialEmbeddingNormalRadial a u r * Real.cos theta,
      (spatialEmbeddingNormalRadial a u r * Real.sin theta,
        -spatialEmbeddingNormalHeight a u r)))

/-- The reflected branch's unit normal has the same Minkowski norm -1. -/
theorem reflectedSpatialEmbeddingUnitNormal3D_minkowskiNorm
    {a u r theta : ℝ} (ha : 1 ≤ a) (hu : 0 < u)
    (hdom : 1 < a * u ^ 2) :
    minkowskiInnerProduct3D
      (reflectedSpatialEmbeddingUnitNormal3D a u r theta)
      (reflectedSpatialEmbeddingUnitNormal3D a u r theta) = -1 := by
  unfold minkowskiInnerProduct3D reflectedSpatialEmbeddingUnitNormal3D
  have h := spatialEmbeddingNormal_minkowskiNorm_eq_neg_one
    (a := a) (u := u) (r := r) ha hu hdom
  have htrig : Real.cos theta ^ 2 + Real.sin theta ^ 2 = 1 := by
    nlinarith [Real.sin_sq_add_cos_sq theta]
  nlinarith [h, htrig]

/-- The reflected unit normal is orthogonal to the meridian tangent. -/
theorem reflectedSpatialEmbeddingNormal_orthogonal_tangentU3D
    {a u r theta : ℝ} (ha : 1 ≤ a) (hu : 0 < u)
    (hdom : 1 < a * u ^ 2) :
    minkowskiInnerProduct3D
      (reflectedSpatialEmbeddingUnitNormal3D a u r theta)
      (reflectedSpatialImmersionTangentU3D a u r theta) = 0 := by
  have htrig : Real.cos theta ^ 2 + Real.sin theta ^ 2 = 1 := by
    nlinarith [Real.sin_sq_add_cos_sq theta]
  unfold minkowskiInnerProduct3D reflectedSpatialEmbeddingUnitNormal3D
    reflectedSpatialImmersionTangentU3D
  calc
    _ = -spatialEmbeddingNormalTime a u r * Real.cosh r
        + spatialEmbeddingNormalRadial a u r * Real.sinh r *
          (Real.cos theta ^ 2 + Real.sin theta ^ 2)
        + spatialEmbeddingNormalHeight a u r * heightU a u r := by ring
    _ = -spatialEmbeddingNormalTime a u r * Real.cosh r
        + spatialEmbeddingNormalRadial a u r * Real.sinh r
        + spatialEmbeddingNormalHeight a u r * heightU a u r := by
          rw [htrig]
          ring
    _ = 0 := spatialEmbeddingNormal_orthogonal_meridian ha hu hdom

/-- The reflected unit normal is orthogonal to the radial tangent. -/
theorem reflectedSpatialEmbeddingNormal_orthogonal_tangentR3D
    {a u r theta : ℝ} (ha : 1 ≤ a) (hu : 0 < u)
    (hdom : 1 < a * u ^ 2) :
    minkowskiInnerProduct3D
      (reflectedSpatialEmbeddingUnitNormal3D a u r theta)
      (reflectedSpatialImmersionTangentR3D a u r theta) = 0 := by
  have htrig : Real.cos theta ^ 2 + Real.sin theta ^ 2 = 1 := by
    nlinarith [Real.sin_sq_add_cos_sq theta]
  unfold minkowskiInnerProduct3D reflectedSpatialEmbeddingUnitNormal3D
    reflectedSpatialImmersionTangentR3D
  calc
    _ = -spatialEmbeddingNormalTime a u r * (u * Real.sinh r)
        + spatialEmbeddingNormalRadial a u r * (u * Real.cosh r) *
          (Real.cos theta ^ 2 + Real.sin theta ^ 2)
        + spatialEmbeddingNormalHeight a u r * heightR a u r := by ring
    _ = -spatialEmbeddingNormalTime a u r * (u * Real.sinh r)
        + spatialEmbeddingNormalRadial a u r * (u * Real.cosh r)
        + spatialEmbeddingNormalHeight a u r * heightR a u r := by
          rw [htrig]
          ring
    _ = 0 := spatialEmbeddingNormal_orthogonal_radial ha hu hdom

/-- The reflected unit normal is orthogonal to the angular tangent. -/
theorem reflectedSpatialEmbeddingNormal_orthogonal_tangentTheta3D
    (a u r theta : ℝ) :
    minkowskiInnerProduct3D
      (reflectedSpatialEmbeddingUnitNormal3D a u r theta)
      (reflectedSpatialImmersionTangentTheta3D u r theta) = 0 := by
  unfold minkowskiInnerProduct3D reflectedSpatialEmbeddingUnitNormal3D
    reflectedSpatialImmersionTangentTheta3D spatialImmersionTangentTheta3D
  ring



/-! ## Angular sector of the spatial second fundamental form

For a spacelike hypersurface in 3+1 Minkowski space we use
B_ij = <N, partial_i partial_j Phi>, where N is the timelike unit normal.
The angular second derivatives are explicit and do not require differentiating
the meridian profile twice. We establish the angular diagonal coefficient
and the two mixed angular coefficients on both reflected branches.
-/

/-- Second angular derivative of the positive-branch spatial immersion. -/
noncomputable def spatialImmersionSecondTangentTheta3D
    (u r theta : ℝ) : ℝ × (ℝ × (ℝ × ℝ)) :=
  (0,
    (-u * Real.sinh r * Real.cos theta,
      (-u * Real.sinh r * Real.sin theta, 0)))

/-- Mixed u-theta second derivative of the positive-branch immersion. -/
noncomputable def spatialImmersionSecondTangentUTheta3D
    (r theta : ℝ) : ℝ × (ℝ × (ℝ × ℝ)) :=
  (0,
    (-Real.sinh r * Real.sin theta,
      (Real.sinh r * Real.cos theta, 0)))

/-- Mixed r-theta second derivative of the positive-branch immersion. -/
noncomputable def spatialImmersionSecondTangentRTheta3D
    (u r theta : ℝ) : ℝ × (ℝ × (ℝ × ℝ)) :=
  (0,
    (-u * Real.cosh r * Real.sin theta,
      (u * Real.cosh r * Real.cos theta, 0)))

/-- Differentiating the angular tangent with respect to u gives the mixed
u-theta second derivative. -/
theorem spatialImmersionTangentTheta3D_hasDerivAt_u
    (u r theta : ℝ) :
    HasDerivAt (fun v : ℝ => spatialImmersionTangentTheta3D v r theta)
      (spatialImmersionSecondTangentUTheta3D r theta) u := by
  have h0 : HasDerivAt (fun _v : ℝ => (0 : ℝ)) 0 u :=
    hasDerivAt_const u _
  have hX : HasDerivAt
      (fun v : ℝ => -v * Real.sinh r * Real.sin theta)
      (-Real.sinh r * Real.sin theta) u := by
    convert (hasDerivAt_id u).const_mul
      (-Real.sinh r * Real.sin theta) using 1
    · ext v
      simp only [id_eq]
      ring
    · ring
  have hY : HasDerivAt
      (fun v : ℝ => v * Real.sinh r * Real.cos theta)
      (Real.sinh r * Real.cos theta) u := by
    convert (hasDerivAt_id u).const_mul
      (Real.sinh r * Real.cos theta) using 1
    · ext v
      simp only [id_eq]
      ring
    · ring
  change HasDerivAt
    (fun v : ℝ => (0,
      (-v * Real.sinh r * Real.sin theta,
        (v * Real.sinh r * Real.cos theta, 0))))
    (spatialImmersionSecondTangentUTheta3D r theta) u
  exact h0.prodMk (hX.prodMk (hY.prodMk h0))

/-- Differentiating the angular tangent with respect to r gives the mixed
r-theta second derivative. -/
theorem spatialImmersionTangentTheta3D_hasDerivAt_r
    (u r theta : ℝ) :
    HasDerivAt (fun v : ℝ => spatialImmersionTangentTheta3D u v theta)
      (spatialImmersionSecondTangentRTheta3D u r theta) r := by
  have h0 : HasDerivAt (fun _v : ℝ => (0 : ℝ)) 0 r :=
    hasDerivAt_const r _
  have hX : HasDerivAt
      (fun v : ℝ => -u * Real.sinh v * Real.sin theta)
      (-u * Real.cosh r * Real.sin theta) r := by
    convert (Real.hasDerivAt_sinh r).const_mul
      (-u * Real.sin theta) using 1
    · ext v
      ring
    · ring
  have hY : HasDerivAt
      (fun v : ℝ => u * Real.sinh v * Real.cos theta)
      (u * Real.cosh r * Real.cos theta) r := by
    convert (Real.hasDerivAt_sinh r).const_mul
      (u * Real.cos theta) using 1
    · ext v
      ring
    · ring
  change HasDerivAt
    (fun v : ℝ => (0,
      (-u * Real.sinh v * Real.sin theta,
        (u * Real.sinh v * Real.cos theta, 0))))
    (spatialImmersionSecondTangentRTheta3D u r theta) r
  exact h0.prodMk (hX.prodMk (hY.prodMk h0))

/-- Differentiating the angular tangent with respect to theta gives the
second angular tangent. -/
theorem spatialImmersionTangentTheta3D_hasDerivAt_theta
    (u r theta : ℝ) :
    HasDerivAt (fun v : ℝ => spatialImmersionTangentTheta3D u r v)
      (spatialImmersionSecondTangentTheta3D u r theta) theta := by
  have h0 : HasDerivAt (fun _v : ℝ => (0 : ℝ)) 0 theta :=
    hasDerivAt_const theta _
  have hX : HasDerivAt
      (fun v : ℝ => -u * Real.sinh r * Real.sin v)
      (-u * Real.sinh r * Real.cos theta) theta := by
    convert (Real.hasDerivAt_sin theta).const_mul
      (-u * Real.sinh r) using 1 <;> ring
  have hY : HasDerivAt
      (fun v : ℝ => u * Real.sinh r * Real.cos v)
      (-u * Real.sinh r * Real.sin theta) theta := by
    convert (Real.hasDerivAt_cos theta).const_mul
      (u * Real.sinh r) using 1 <;> ring
  change HasDerivAt
    (fun v : ℝ => (0,
      (-u * Real.sinh r * Real.sin v,
        (u * Real.sinh r * Real.cos v, 0))))
    (spatialImmersionSecondTangentTheta3D u r theta) theta
  exact h0.prodMk (hX.prodMk (hY.prodMk h0))

/-- Angular diagonal component of the spatial second fundamental form,
defined using B_ij = <N, partial_i partial_j Phi>. -/
noncomputable def spatialSecondFundamentalForm3DThetaTheta
    (a u r theta : ℝ) : ℝ :=
  minkowskiInnerProduct3D
    (spatialEmbeddingUnitNormal3D a u r theta)
    (spatialImmersionSecondTangentTheta3D u r theta)

/-- The angular diagonal second fundamental form has a simple closed form:
B_theta-theta = -u sinh(r) N_R. -/
theorem spatialSecondFundamentalForm3DThetaTheta_eq
    (a u r theta : ℝ) :
    spatialSecondFundamentalForm3DThetaTheta a u r theta =
      -(u * Real.sinh r) * spatialEmbeddingNormalRadial a u r := by
  have htrig : Real.cos theta ^ 2 + Real.sin theta ^ 2 = 1 := by
    nlinarith [Real.sin_sq_add_cos_sq theta]
  unfold spatialSecondFundamentalForm3DThetaTheta
    minkowskiInnerProduct3D spatialEmbeddingUnitNormal3D
    spatialImmersionSecondTangentTheta3D
  calc
    _ = -(u * Real.sinh r) * spatialEmbeddingNormalRadial a u r *
          (Real.cos theta ^ 2 + Real.sin theta ^ 2) := by ring
    _ = -(u * Real.sinh r) * spatialEmbeddingNormalRadial a u r := by
      rw [htrig]
      ring

/-- The mixed u-theta second fundamental form coefficient vanishes. -/
noncomputable def spatialSecondFundamentalForm3DUTheta
    (a u r theta : ℝ) : ℝ :=
  minkowskiInnerProduct3D
    (spatialEmbeddingUnitNormal3D a u r theta)
    (spatialImmersionSecondTangentUTheta3D r theta)

theorem spatialSecondFundamentalForm3DUTheta_eq_zero
    (a u r theta : ℝ) :
    spatialSecondFundamentalForm3DUTheta a u r theta = 0 := by
  unfold spatialSecondFundamentalForm3DUTheta minkowskiInnerProduct3D
    spatialEmbeddingUnitNormal3D spatialImmersionSecondTangentUTheta3D
  ring

/-- The mixed r-theta second fundamental form coefficient vanishes. -/
noncomputable def spatialSecondFundamentalForm3DRTheta
    (a u r theta : ℝ) : ℝ :=
  minkowskiInnerProduct3D
    (spatialEmbeddingUnitNormal3D a u r theta)
    (spatialImmersionSecondTangentRTheta3D u r theta)

theorem spatialSecondFundamentalForm3DRTheta_eq_zero
    (a u r theta : ℝ) :
    spatialSecondFundamentalForm3DRTheta a u r theta = 0 := by
  unfold spatialSecondFundamentalForm3DRTheta minkowskiInnerProduct3D
    spatialEmbeddingUnitNormal3D spatialImmersionSecondTangentRTheta3D
  ring

/-- The reflected branch has the same angular second derivative, because
the reflected height is independent of the angular variable. -/
theorem reflectedSpatialImmersionTangentTheta3D_hasDerivAt_theta
    (u r theta : ℝ) :
    HasDerivAt (fun v : ℝ => reflectedSpatialImmersionTangentTheta3D u r v)
      (spatialImmersionSecondTangentTheta3D u r theta) theta := by
  simpa [reflectedSpatialImmersionTangentTheta3D] using
    spatialImmersionTangentTheta3D_hasDerivAt_theta u r theta

/-- Angular diagonal second fundamental form coefficient on the reflected
branch; its final normal component does not contribute to angular curvature. -/
noncomputable def reflectedSpatialSecondFundamentalForm3DThetaTheta
    (a u r theta : ℝ) : ℝ :=
  minkowskiInnerProduct3D
    (reflectedSpatialEmbeddingUnitNormal3D a u r theta)
    (spatialImmersionSecondTangentTheta3D u r theta)

theorem reflectedSpatialSecondFundamentalForm3DThetaTheta_eq
    (a u r theta : ℝ) :
    reflectedSpatialSecondFundamentalForm3DThetaTheta a u r theta =
      spatialSecondFundamentalForm3DThetaTheta a u r theta := by
  unfold reflectedSpatialSecondFundamentalForm3DThetaTheta
    spatialSecondFundamentalForm3DThetaTheta
    minkowskiInnerProduct3D reflectedSpatialEmbeddingUnitNormal3D
    spatialEmbeddingUnitNormal3D
    spatialImmersionSecondTangentTheta3D
  ring




/-! ## Meridional radial second derivative and B_rr

The radial second derivative of the Gaussian-tapered height is still
explicit. This gives the rr component of the spatial second fundamental
form without yet requiring the more involved uu and ur derivatives.
-/

/-- The radial derivative of heightR, equivalently F_rr. -/
theorem heightR_hasDerivAt_r {a u r : ℝ} :
    HasDerivAt (fun s : ℝ => heightR a u s)
      (2 * u ^ 2 * profileGap a u * taperWeight u r *
        (1 - 2 * (u * r) ^ 2)) r := by
  have harg : HasDerivAt (taperArgument u) u r := by
    change HasDerivAt (fun s : ℝ => u * s) u r
    simpa using (hasDerivAt_id r).const_mul u
  have hprod :=
    (taperWeight_hasDerivAt_r u r).mul harg
  have hscale :=
    hprod.const_mul (2 * u * profileGap a u)
  convert hscale using 1
  · ext s
    simp [heightR, taperArgument]
    ring
  · simp [taperArgument]
    ring

/-- The rr second derivative of the positive-branch spatial immersion. -/
noncomputable def spatialImmersionSecondTangentRR3D
    (a u r theta : ℝ) : ℝ × (ℝ × (ℝ × ℝ)) :=
  (u * Real.cosh r,
    (u * Real.sinh r * Real.cos theta,
      (u * Real.sinh r * Real.sin theta,
        2 * u ^ 2 * profileGap a u * taperWeight u r *
          (1 - 2 * (u * r) ^ 2))))

/-- Differentiating the r-coordinate tangent in r gives the rr second
derivative vector. -/
theorem spatialImmersionTangentR3D_hasDerivAt_r
    {a u r theta : ℝ} :
    HasDerivAt (fun s : ℝ => spatialImmersionTangentR3D a u s theta)
      (spatialImmersionSecondTangentRR3D a u r theta) r := by
  have hT : HasDerivAt (fun s : ℝ => u * Real.sinh s)
      (u * Real.cosh r) r :=
    (Real.hasDerivAt_sinh r).const_mul u
  have hX : HasDerivAt
      (fun s : ℝ => u * Real.cosh s * Real.cos theta)
      (u * Real.sinh r * Real.cos theta) r := by
    simpa using ((Real.hasDerivAt_cosh r).const_mul u).mul_const
      (Real.cos theta)
  have hY : HasDerivAt
      (fun s : ℝ => u * Real.cosh s * Real.sin theta)
      (u * Real.sinh r * Real.sin theta) r := by
    simpa using ((Real.hasDerivAt_cosh r).const_mul u).mul_const
      (Real.sin theta)
  have hZ := heightR_hasDerivAt_r (a := a) (u := u) (r := r)
  change HasDerivAt
    (fun s : ℝ => (u * Real.sinh s,
      (u * Real.cosh s * Real.cos theta,
        (u * Real.cosh s * Real.sin theta, heightR a u s))))
    (spatialImmersionSecondTangentRR3D a u r theta) r
  exact hT.prodMk (hX.prodMk (hY.prodMk hZ))

/-- The rr component of the spatial second fundamental form. -/
noncomputable def spatialSecondFundamentalForm3DRR
    (a u r theta : ℝ) : ℝ :=
  minkowskiInnerProduct3D
    (spatialEmbeddingUnitNormal3D a u r theta)
    (spatialImmersionSecondTangentRR3D a u r theta)

/-- Closed formula for B_rr in terms of the unit normal and the height
derivatives: B_rr = N_Z (F_rr - u F_u). -/
theorem spatialSecondFundamentalForm3DRR_eq
    {a u r theta : ℝ} (ha : 1 ≤ a) (hu : 0 < u)
    (hdom : 1 < a * u ^ 2) :
    spatialSecondFundamentalForm3DRR a u r theta =
      spatialEmbeddingNormalHeight a u r *
        (2 * u ^ 2 * profileGap a u * taperWeight u r *
          (1 - 2 * (u * r) ^ 2) - u * heightU a u r) := by
  have htrig : Real.cos theta ^ 2 + Real.sin theta ^ 2 = 1 := by
    nlinarith [Real.sin_sq_add_cos_sq theta]
  have hnormal :=
    spatialEmbeddingNormal_orthogonal_meridian
      (a := a) (u := u) (r := r) ha hu hdom
  have hnormal' :
      -spatialEmbeddingNormalTime a u r * Real.cosh r
        + spatialEmbeddingNormalRadial a u r * Real.sinh r =
      -spatialEmbeddingNormalHeight a u r * heightU a u r := by
    linarith
  unfold spatialSecondFundamentalForm3DRR minkowskiInnerProduct3D
    spatialEmbeddingUnitNormal3D spatialImmersionSecondTangentRR3D
  calc
    _ = u * (-spatialEmbeddingNormalTime a u r * Real.cosh r
        + spatialEmbeddingNormalRadial a u r * Real.sinh r *
          (Real.cos theta ^ 2 + Real.sin theta ^ 2))
        + spatialEmbeddingNormalHeight a u r *
          (2 * u ^ 2 * profileGap a u * taperWeight u r *
            (1 - 2 * (u * r) ^ 2)) := by ring
    _ = u * (-spatialEmbeddingNormalTime a u r * Real.cosh r
        + spatialEmbeddingNormalRadial a u r * Real.sinh r)
        + spatialEmbeddingNormalHeight a u r *
          (2 * u ^ 2 * profileGap a u * taperWeight u r *
            (1 - 2 * (u * r) ^ 2)) := by
          rw [htrig]
          ring
    _ = spatialEmbeddingNormalHeight a u r *
        (2 * u ^ 2 * profileGap a u * taperWeight u r *
          (1 - 2 * (u * r) ^ 2) - u * heightU a u r) := by
          rw [hnormal']
          ring




/-! ## Mixed meridional second derivative and B_ur

Differentiating F_r = 2 u^2 r G_a(u) exp(-(ur)^2) in u gives
the mixed derivative F_ur. We then contract the mixed immersion
derivative with the unit normal and use its already proved radial
orthogonality identity to obtain B_ur.
-/

/-- The meridian derivative of the radial height derivative F_r. -/
theorem heightR_hasDerivAt_u {a u r : ℝ}
    (ha : 0 < a) (hu : 0 < u) (hdom : 1 < a * u ^ 2) :
    HasDerivAt (fun s : ℝ => heightR a s r)
      (4 * u * r * profileGap a u * taperWeight u r
        - 2 * u ^ 2 * r * slopeExcess a u * taperWeight u r
        - 4 * u ^ 3 * r ^ 3 * profileGap a u * taperWeight u r) u := by
  have hpow : HasDerivAt (fun s : ℝ => s ^ 2) (2 * u) u := by
    convert (hasDerivAt_id u).pow 2 using 1
    · rfl
    · norm_num
  have hgap := profileGap_hasDerivAt ha hu hdom
  have hweight := taperWeight_hasDerivAt_u u r
  have hprod := (hpow.mul hgap).mul hweight
  have hscale := hprod.const_mul (2 * r)
  convert hscale using 1
  · ext s
    simp [heightR, taperArgument]
    ring
  · dsimp
    ring

/-- The mixed u-r second derivative vector of the positive spatial immersion. -/
noncomputable def spatialImmersionSecondTangentUR3D
    (a u r theta : ℝ) : ℝ × (ℝ × (ℝ × ℝ)) :=
  (Real.sinh r,
    (Real.cosh r * Real.cos theta,
      (Real.cosh r * Real.sin theta,
        4 * u * r * profileGap a u * taperWeight u r
          - 2 * u ^ 2 * r * slopeExcess a u * taperWeight u r
          - 4 * u ^ 3 * r ^ 3 * profileGap a u * taperWeight u r)))

/-- Differentiating the r-coordinate tangent in u yields the mixed
second derivative vector. -/
theorem spatialImmersionTangentR3D_hasDerivAt_u
    {a u r theta : ℝ} (ha : 0 < a) (hu : 0 < u)
    (hdom : 1 < a * u ^ 2) :
    HasDerivAt (fun s : ℝ => spatialImmersionTangentR3D a s r theta)
      (spatialImmersionSecondTangentUR3D a u r theta) u := by
  have hT : HasDerivAt (fun s : ℝ => s * Real.sinh r)
      (Real.sinh r) u := by
    simpa using (hasDerivAt_id u).mul_const (Real.sinh r)
  have hX : HasDerivAt
      (fun s : ℝ => (s * Real.cosh r) * Real.cos theta)
      (Real.cosh r * Real.cos theta) u := by
    convert ((hasDerivAt_id u).mul_const (Real.cosh r)).mul_const
      (Real.cos theta) using 1
    · ext s
      simp only [id_eq]
    · ring
  have hY : HasDerivAt
      (fun s : ℝ => (s * Real.cosh r) * Real.sin theta)
      (Real.cosh r * Real.sin theta) u := by
    convert ((hasDerivAt_id u).mul_const (Real.cosh r)).mul_const
      (Real.sin theta) using 1
    · ext s
      simp only [id_eq]
    · ring
  have hZ := heightR_hasDerivAt_u (a := a) (u := u) (r := r) ha hu hdom
  change HasDerivAt
    (fun s : ℝ => (s * Real.sinh r,
      ((s * Real.cosh r) * Real.cos theta,
        ((s * Real.cosh r) * Real.sin theta, heightR a s r))))
    (spatialImmersionSecondTangentUR3D a u r theta) u
  exact hT.prodMk (hX.prodMk (hY.prodMk hZ))

/-- The mixed u-r component of the spatial second fundamental form. -/
noncomputable def spatialSecondFundamentalForm3DUR
    (a u r theta : ℝ) : ℝ :=
  minkowskiInnerProduct3D
    (spatialEmbeddingUnitNormal3D a u r theta)
    (spatialImmersionSecondTangentUR3D a u r theta)

/-- Closed formula for B_ur. The normal's radial orthogonality identity
eliminates its time and hyperbolic-radial components. -/
theorem spatialSecondFundamentalForm3DUR_eq
    {a u r theta : ℝ} (ha : 1 ≤ a) (hu : 0 < u)
    (hdom : 1 < a * u ^ 2) :
    spatialSecondFundamentalForm3DUR a u r theta =
      spatialEmbeddingNormalHeight a u r *
        (2 * u * r * taperWeight u r *
          (profileGap a u * (1 - 2 * u ^ 2 * r ^ 2)
            - u * slopeExcess a u)) := by
  have htrig : Real.cos theta ^ 2 + Real.sin theta ^ 2 = 1 := by
    nlinarith [Real.sin_sq_add_cos_sq theta]
  have hradial :=
    spatialEmbeddingNormal_orthogonal_radial
      (a := a) (u := u) (r := r) ha hu hdom
  have hradial' :
      u * (-spatialEmbeddingNormalTime a u r * Real.sinh r
        + spatialEmbeddingNormalRadial a u r * Real.cosh r)
      = -spatialEmbeddingNormalHeight a u r * heightR a u r := by
    nlinarith [hradial]
  have hden : u ≠ 0 := ne_of_gt hu
  unfold spatialSecondFundamentalForm3DUR minkowskiInnerProduct3D
    spatialEmbeddingUnitNormal3D spatialImmersionSecondTangentUR3D
  calc
    _ = -spatialEmbeddingNormalTime a u r * Real.sinh r
        + spatialEmbeddingNormalRadial a u r * Real.cosh r *
          (Real.cos theta ^ 2 + Real.sin theta ^ 2)
        + spatialEmbeddingNormalHeight a u r *
          (4 * u * r * profileGap a u * taperWeight u r
            - 2 * u ^ 2 * r * slopeExcess a u * taperWeight u r
            - 4 * u ^ 3 * r ^ 3 * profileGap a u * taperWeight u r) := by ring_nf
    _ = -spatialEmbeddingNormalTime a u r * Real.sinh r
        + spatialEmbeddingNormalRadial a u r * Real.cosh r
        + spatialEmbeddingNormalHeight a u r *
          (4 * u * r * profileGap a u * taperWeight u r
            - 2 * u ^ 2 * r * slopeExcess a u * taperWeight u r
            - 4 * u ^ 3 * r ^ 3 * profileGap a u * taperWeight u r) := by
          rw [htrig]
          ring
    _ = spatialEmbeddingNormalHeight a u r *
          (2 * u * r * taperWeight u r *
            (profileGap a u * (1 - 2 * u ^ 2 * r ^ 2)
              - u * slopeExcess a u)) := by
          have hform :
              u * (4 * u * r * profileGap a u * taperWeight u r
                - 2 * u ^ 2 * r * slopeExcess a u * taperWeight u r
                - 4 * u ^ 3 * r ^ 3 * profileGap a u * taperWeight u r)
                - heightR a u r =
              u * (2 * u * r * taperWeight u r *
                (profileGap a u * (1 - 2 * u ^ 2 * r ^ 2)
                  - u * slopeExcess a u)) := by
            simp [heightR, taperArgument]
            ring_nf
          apply (mul_left_cancel₀ hden)
          calc
            u * (-spatialEmbeddingNormalTime a u r * Real.sinh r
                + spatialEmbeddingNormalRadial a u r * Real.cosh r
                + spatialEmbeddingNormalHeight a u r *
                  (4 * u * r * profileGap a u * taperWeight u r
                    - 2 * u ^ 2 * r * slopeExcess a u * taperWeight u r
                    - 4 * u ^ 3 * r ^ 3 * profileGap a u * taperWeight u r))
                = u * (-spatialEmbeddingNormalTime a u r * Real.sinh r
                    + spatialEmbeddingNormalRadial a u r * Real.cosh r)
                  + spatialEmbeddingNormalHeight a u r *
                    (u * (4 * u * r * profileGap a u * taperWeight u r
                      - 2 * u ^ 2 * r * slopeExcess a u * taperWeight u r
                      - 4 * u ^ 3 * r ^ 3 * profileGap a u * taperWeight u r)) := by ring
            _ = -spatialEmbeddingNormalHeight a u r * heightR a u r
                  + spatialEmbeddingNormalHeight a u r *
                    (u * (4 * u * r * profileGap a u * taperWeight u r
                      - 2 * u ^ 2 * r * slopeExcess a u * taperWeight u r
                      - 4 * u ^ 3 * r ^ 3 * profileGap a u * taperWeight u r)) := by
                  rw [hradial']
            _ = spatialEmbeddingNormalHeight a u r *
                  (u * (4 * u * r * profileGap a u * taperWeight u r
                    - 2 * u ^ 2 * r * slopeExcess a u * taperWeight u r
                    - 4 * u ^ 3 * r ^ 3 * profileGap a u * taperWeight u r)
                    - heightR a u r) := by ring
            _ = spatialEmbeddingNormalHeight a u r *
                  (u * (2 * u * r * taperWeight u r *
                    (profileGap a u * (1 - 2 * u ^ 2 * r ^ 2)
                      - u * slopeExcess a u))) := by
                  rw [hform]
            _ = u * (spatialEmbeddingNormalHeight a u r *
                  (2 * u * r * taperWeight u r *
                    (profileGap a u * (1 - 2 * u ^ 2 * r ^ 2)
                      - u * slopeExcess a u))) := by ring

/-! ## The uu second derivative and the last diagonal component of B

The remaining meridional diagonal coefficient is obtained by differentiating
the original profile derivative and then the Gaussian-tapered height
derivative. The intermediate formulas retain the profile gap and slope
excess explicitly.
-/

/-- The second derivative of the original curve profile. -/
noncomputable def profileDerivativeSecond (a u : ℝ) : ℝ :=
  ((a - 3 / (a * u ^ 4)) * curveProfile a u
      - (a * u + 1 / (a * u ^ 3)) * profileDerivative a u) /
    curveProfile a u ^ 2

/-- The profile derivative is differentiable on the positive interior branch. -/
theorem profileDerivative_hasDerivAt {a u : ℝ}
    (ha : 0 < a) (hu : 0 < u) (hdom : 1 < a * u ^ 2) :
    HasDerivAt (profileDerivative a) (profileDerivativeSecond a u) u := by
  have hpow : HasDerivAt (fun s : ℝ => s ^ 3) (3 * u ^ 2) u := by
    convert (hasDerivAt_id u).pow 3 using 1
    · rfl
    · norm_num
  have hlinear : HasDerivAt (fun s : ℝ => a * s) a u := by
    simpa using (hasDerivAt_id u).const_mul a
  have hden : HasDerivAt (fun s : ℝ => a * s ^ 3)
      (3 * a * u ^ 2) u := by
    convert hpow.const_mul a using 1 <;> ring
  have hinv := hden.inv
    (ne_of_gt (mul_pos ha (pow_pos hu 3)))
  have hnum : HasDerivAt
      (fun s : ℝ => a * s + 1 / (a * s ^ 3))
      (a - 3 / (a * u ^ 4)) u := by
    convert hlinear.add hinv using 1
    · ext s
      simp [one_div]
    · field_simp [ne_of_gt ha, ne_of_gt hu]
      <;> ring
  have hrad := curveProfile_radicand_pos ha hu hdom
  have hcurvepos : 0 < curveProfile a u :=
    Real.sqrt_pos.2 hrad
  have hquot := hnum.div
    (curveProfile_hasDerivAt ha hu hdom) (ne_of_gt hcurvepos)
  change HasDerivAt
    (fun s : ℝ => (a * s + 1 / (a * s ^ 3)) / curveProfile a s)
    (profileDerivativeSecond a u) u
  convert hquot using 1
  unfold profileDerivativeSecond
  field_simp [ne_of_gt hcurvepos, ne_of_gt ha, ne_of_gt hu]
  <;> ring_nf

/-- The slope excess has derivative equal to the second derivative of the
original profile. -/
theorem slopeExcess_hasDerivAt {a u : ℝ}
    (ha : 0 < a) (hu : 0 < u) (hdom : 1 < a * u ^ 2) :
    HasDerivAt (slopeExcess a) (profileDerivativeSecond a u) u := by
  have hprofile := profileDerivative_hasDerivAt ha hu hdom
  have hconstant : HasDerivAt (fun _ : ℝ => Real.sqrt a) 0 u :=
    hasDerivAt_const u _
  change HasDerivAt
    (fun s : ℝ => profileDerivative a s - Real.sqrt a)
    (profileDerivativeSecond a u) u
  convert hprofile.sub hconstant using 1 <;> simp

/-- Differentiating the radial increment in the meridian coordinate. -/
theorem radialIncrement_hasDerivAt_u {a u r : ℝ}
    (ha : 0 < a) (hu : 0 < u) (hdom : 1 < a * u ^ 2) :
    HasDerivAt (fun s : ℝ => radialIncrement a s r)
      (profileDerivativeSecond a u
        + 2 * r ^ 2 * (profileGap a u - u * slopeExcess a u)) u := by
  have hgap := profileGap_hasDerivAt ha hu hdom
  have hlinear := hasDerivAt_id u
  have hproduct := hlinear.mul hgap
  have hscale := hproduct.const_mul (2 * r ^ 2)
  have hsum := (slopeExcess_hasDerivAt ha hu hdom).add hscale
  convert hsum using 1
  · ext s
    by_cases hs : s = 0
    · simp [radialIncrement, taperArgument, hs]
    · simp [radialIncrement, taperArgument]
      field_simp [hs]
      <;> ring
  · simp only [id_eq]
    ring

/-- The second meridian derivative of the Gaussian-tapered height. -/
noncomputable def heightUU (a u r : ℝ) : ℝ :=
  (-2 * u * r ^ 2 * taperWeight u r) * radialIncrement a u r
    + taperWeight u r *
        (profileDerivativeSecond a u
          + 2 * r ^ 2 * (profileGap a u - u * slopeExcess a u))

/-- The meridian derivative of the height derivative is exactly heightUU. -/
theorem heightU_hasDerivAt_u {a u r : ℝ}
    (ha : 0 < a) (hu : 0 < u) (hdom : 1 < a * u ^ 2) :
    HasDerivAt (fun s : ℝ => heightU a s r) (heightUU a u r) u := by
  have hconstant : HasDerivAt (fun _ : ℝ => Real.sqrt a) 0 u :=
    hasDerivAt_const u _
  have hproduct :=
    (taperWeight_hasDerivAt_u (u := u) (r := r)).mul
      (radialIncrement_hasDerivAt_u (a := a) (u := u) (r := r)
        ha hu hdom)
  have hsum := hconstant.add hproduct
  unfold heightU
  convert hsum using 1
  unfold heightUU
  ring

/-- The uu second derivative vector of the positive spatial immersion. -/
noncomputable def spatialImmersionSecondTangentUU3D
    (a u r theta : ℝ) : ℝ × (ℝ × (ℝ × ℝ)) :=
  (0, (0, (0, heightUU a u r)))

/-- Differentiating the meridian tangent in u yields the uu second derivative. -/
theorem spatialImmersionTangentU3D_hasDerivAt_u
    {a u r theta : ℝ} (ha : 0 < a) (hu : 0 < u)
    (hdom : 1 < a * u ^ 2) :
    HasDerivAt (fun s : ℝ => spatialImmersionTangentU3D a s r theta)
      (spatialImmersionSecondTangentUU3D a u r theta) u := by
  have hT : HasDerivAt (fun _ : ℝ => Real.cosh r) 0 u :=
    hasDerivAt_const u _
  have hX : HasDerivAt
      (fun _ : ℝ => Real.sinh r * Real.cos theta) 0 u :=
    hasDerivAt_const u _
  have hY : HasDerivAt
      (fun _ : ℝ => Real.sinh r * Real.sin theta) 0 u :=
    hasDerivAt_const u _
  have hZ := heightU_hasDerivAt_u
    (a := a) (u := u) (r := r) ha hu hdom
  change HasDerivAt
    (fun s : ℝ => (Real.cosh r,
      (Real.sinh r * Real.cos theta,
        (Real.sinh r * Real.sin theta, heightU a s r))))
    (spatialImmersionSecondTangentUU3D a u r theta) u
  exact hT.prodMk (hX.prodMk (hY.prodMk hZ))

/-- The uu component of the spatial second fundamental form. -/
noncomputable def spatialSecondFundamentalForm3DUU
    (a u r theta : ℝ) : ℝ :=
  minkowskiInnerProduct3D
    (spatialEmbeddingUnitNormal3D a u r theta)
    (spatialImmersionSecondTangentUU3D a u r theta)

/-- The uu second fundamental form is the normal height component times
the second meridian derivative. -/
theorem spatialSecondFundamentalForm3DUU_eq
    (a u r theta : ℝ) :
    spatialSecondFundamentalForm3DUU a u r theta =
      spatialEmbeddingNormalHeight a u r * heightUU a u r := by
  unfold spatialSecondFundamentalForm3DUU minkowskiInnerProduct3D
    spatialEmbeddingUnitNormal3D spatialImmersionSecondTangentUU3D
  ring


/-! ## Gauss-equation scalar curvature of the three-dimensional slice

The radial metric block is H = [[F_u^2 - 1, F_u F_r],
[F_u F_r, u^2 + F_r^2]], with determinant D = radialGramDeterminant.
The angular metric coefficient is Q = (u sinh r)^2. The radial shape
operator is H^{-1} B_radial. Its trace and determinant are computed below
from the explicit inverse of H. The angular principal curvature is
B_theta_theta / Q.

For a spacelike hypersurface with a unit timelike normal in flat Minkowski
space, the Gauss equation gives the scalar curvature as
tr(S^2) - (tr S)^2. Since the angular block is decoupled, this reduces to
-2 (det(S_radial) + lambda_theta tr(S_radial)). The definitions below
encode this Gauss-equation expression; they are not a separate
Christoffel-symbol/Ricci-tensor computation.
-/

/-- The uu entry of the radial shape operator H^{-1} B. -/
noncomputable def spatialGaussRadialShapeUU3D
    (a u r theta : ℝ) : ℝ :=
  ((u ^ 2 + heightR a u r ^ 2) *
      spatialSecondFundamentalForm3DUU a u r theta
    - heightU a u r * heightR a u r *
      spatialSecondFundamentalForm3DUR a u r theta) /
    radialGramDeterminant a u r

/-- The ur entry of the radial shape operator H^{-1} B. -/
noncomputable def spatialGaussRadialShapeUR3D
    (a u r theta : ℝ) : ℝ :=
  ((u ^ 2 + heightR a u r ^ 2) *
      spatialSecondFundamentalForm3DUR a u r theta
    - heightU a u r * heightR a u r *
      spatialSecondFundamentalForm3DRR a u r theta) /
    radialGramDeterminant a u r

/-- The ru entry of the radial shape operator H^{-1} B. -/
noncomputable def spatialGaussRadialShapeRU3D
    (a u r theta : ℝ) : ℝ :=
  (-(heightU a u r * heightR a u r) *
      spatialSecondFundamentalForm3DUU a u r theta
    + (heightU a u r ^ 2 - 1) *
      spatialSecondFundamentalForm3DUR a u r theta) /
    radialGramDeterminant a u r

/-- The rr entry of the radial shape operator H^{-1} B. -/
noncomputable def spatialGaussRadialShapeRR3D
    (a u r theta : ℝ) : ℝ :=
  (-(heightU a u r * heightR a u r) *
      spatialSecondFundamentalForm3DUR a u r theta
    + (heightU a u r ^ 2 - 1) *
      spatialSecondFundamentalForm3DRR a u r theta) /
    radialGramDeterminant a u r

/-- Trace of the radial 2 by 2 shape operator. -/
noncomputable def spatialGaussRadialTrace3D
    (a u r theta : ℝ) : ℝ :=
  spatialGaussRadialShapeUU3D a u r theta
    + spatialGaussRadialShapeRR3D a u r theta

/-- Determinant of the radial 2 by 2 shape operator. -/
noncomputable def spatialGaussRadialDeterminant3D
    (a u r theta : ℝ) : ℝ :=
  spatialGaussRadialShapeUU3D a u r theta *
      spatialGaussRadialShapeRR3D a u r theta
    - spatialGaussRadialShapeUR3D a u r theta *
      spatialGaussRadialShapeRU3D a u r theta

/-- The angular principal curvature B_theta_theta / Q. -/
noncomputable def spatialGaussAngularPrincipalCurvature3D
    (a u r theta : ℝ) : ℝ :=
  spatialSecondFundamentalForm3DThetaTheta a u r theta /
    (u * Real.sinh r) ^ 2

/-- Scalar curvature prescribed by the timelike Gauss equation for the
positive-branch spatial hypersurface. -/
noncomputable def spatialGaussScalar3D
    (a u r theta : ℝ) : ℝ :=
  -2 * (spatialGaussRadialDeterminant3D a u r theta
    + spatialGaussAngularPrincipalCurvature3D a u r theta *
      spatialGaussRadialTrace3D a u r theta)

/-- Algebraic form of the timelike-normal Gauss contraction for a
block-diagonal 3-dimensional shape operator. -/
theorem timelikeGaussScalar3D_block_identity
    (s11 s12 s21 s22 lambda : ℝ) :
    (s11 ^ 2 + 2 * s12 * s21 + s22 ^ 2 + lambda ^ 2)
        - (s11 + s22 + lambda) ^ 2
      = -2 * ((s11 * s22 - s12 * s21)
        + lambda * (s11 + s22)) := by
  ring

/-! ## Hamiltonian constraint of the actual moving Minkowski embedding

For the true moving embedding, the ADM spatial shape operator is the
shape operator already computed from the timelike Minkowski normal (up to
the overall sign convention for K). The timelike Gauss identity therefore
gives R^(3) = K_ij K^ij - K^2. The Hamiltonian combination vanishes.
This is distinct from the unit-lapse, zero-shift spacetime ansatz, whose
time-derivative K was studied separately above.
-/

/-- Trace of the full three-dimensional shape operator of the embedded
spatial slice, including its angular principal curvature. -/
noncomputable def spatialEmbeddingShapeTrace3D
    (a u r theta : ℝ) : ℝ :=
  spatialGaussRadialTrace3D a u r theta
    + spatialGaussAngularPrincipalCurvature3D a u r theta

/-- The contraction K_ij K^ij, written as tr(S^2) for the radial block
and the angular principal curvature. -/
noncomputable def spatialEmbeddingShapeNormSquared3D
    (a u r theta : ℝ) : ℝ :=
  spatialGaussRadialShapeUU3D a u r theta ^ 2
    + 2 * spatialGaussRadialShapeUR3D a u r theta
        * spatialGaussRadialShapeRU3D a u r theta
    + spatialGaussRadialShapeRR3D a u r theta ^ 2
    + spatialGaussAngularPrincipalCurvature3D a u r theta ^ 2

/-- The geometric Hamiltonian-constraint combination for the actual
spacelike hypersurface in flat 3+1 Minkowski space. -/
noncomputable def movingEmbeddingHamiltonianConstraintScalar3D
    (a u r theta : ℝ) : ℝ :=
  spatialGaussScalar3D a u r theta
    + spatialEmbeddingShapeTrace3D a u r theta ^ 2
    - spatialEmbeddingShapeNormSquared3D a u r theta

/-- The Hamiltonian constraint vanishes identically for the actual
Minkowski-embedded hypersurface: its spatial curvature is exactly
compensated by its own second-fundamental-form invariants. -/
theorem movingEmbeddingHamiltonianConstraintScalar3D_eq_zero
    (a u r theta : ℝ) :
    movingEmbeddingHamiltonianConstraintScalar3D a u r theta = 0 := by
  have hblock := timelikeGaussScalar3D_block_identity
    (spatialGaussRadialShapeUU3D a u r theta)
    (spatialGaussRadialShapeUR3D a u r theta)
    (spatialGaussRadialShapeRU3D a u r theta)
    (spatialGaussRadialShapeRR3D a u r theta)
    (spatialGaussAngularPrincipalCurvature3D a u r theta)
  unfold movingEmbeddingHamiltonianConstraintScalar3D
    spatialEmbeddingShapeTrace3D
    spatialEmbeddingShapeNormSquared3D
    spatialGaussScalar3D
    spatialGaussRadialDeterminant3D
    spatialGaussRadialTrace3D
  linarith

/-- The embedded slice's extrinsic-curvature kinetic combination is
exactly the negative of its intrinsic scalar curvature. -/
theorem movingEmbeddingExtrinsicCompensation3D_eq_negSpatialScalar
    (a u r theta : ℝ) :
    spatialEmbeddingShapeTrace3D a u r theta ^ 2
      - spatialEmbeddingShapeNormSquared3D a u r theta
      = -spatialGaussScalar3D a u r theta := by
  have h := movingEmbeddingHamiltonianConstraintScalar3D_eq_zero
    a u r theta
  unfold movingEmbeddingHamiltonianConstraintScalar3D at h
  linarith

/-- The radial trace is the standard closed formula obtained by applying
the inverse radial metric block to the radial second fundamental form. -/
theorem spatialGaussRadialTrace3D_eq_explicit
    (a u r theta : ℝ) :
    spatialGaussRadialTrace3D a u r theta =
      ((u ^ 2 + heightR a u r ^ 2) *
          spatialSecondFundamentalForm3DUU a u r theta
        - 2 * heightU a u r * heightR a u r *
          spatialSecondFundamentalForm3DUR a u r theta
        + (heightU a u r ^ 2 - 1) *
          spatialSecondFundamentalForm3DRR a u r theta) /
        radialGramDeterminant a u r := by
  unfold spatialGaussRadialTrace3D spatialGaussRadialShapeUU3D
    spatialGaussRadialShapeRR3D
  ring

/-- The determinant of the radial shape operator equals det(B_radial) / det(H).
The radial metric determinant is strictly positive on the admissible
interior chart. -/
theorem spatialGaussRadialDeterminant3D_eq_explicit
    {a u r theta : ℝ} (ha : 1 ≤ a) (hu : 0 < u)
    (hdom : 1 < a * u ^ 2) :
    spatialGaussRadialDeterminant3D a u r theta =
      (spatialSecondFundamentalForm3DUU a u r theta *
          spatialSecondFundamentalForm3DRR a u r theta
        - spatialSecondFundamentalForm3DUR a u r theta ^ 2) /
        radialGramDeterminant a u r := by
  have hD : radialGramDeterminant a u r ≠ 0 :=
    ne_of_gt (radialGramDeterminant_pos ha hu hdom)
  unfold spatialGaussRadialDeterminant3D spatialGaussRadialShapeUU3D
    spatialGaussRadialShapeUR3D spatialGaussRadialShapeRU3D
    spatialGaussRadialShapeRR3D
  field_simp [hD]
  unfold radialGramDeterminant
  <;> ring_nf

/-- Both denominators in the Gauss-equation scalar are positive on the
admissible interior chart u > 0, a u^2 > 1, r > 0. -/
theorem spatialGaussDenominators_pos
    {a u r : ℝ} (ha : 1 ≤ a) (hu : 0 < u)
    (hdom : 1 < a * u ^ 2) (hsinh : 0 < Real.sinh r) :
    0 < radialGramDeterminant a u r
      ∧ 0 < (u * Real.sinh r) ^ 2 := by
  constructor
  · exact radialGramDeterminant_pos ha hu hdom
  · exact sq_pos_of_pos (mul_pos hu hsinh)


/-! ## ADM Hamiltonian constraint and the required energy density

For the synchronous ansatz with lapse one and shift zero, the ADM
Hamiltonian constraint (in units G = c = 1) is
R^(3) + K^2 - K_ij K^ij = 16 pi rho.

The angular metric coefficient is independent of time, hence
K_theta_theta = 0. The remaining radial block is a symmetric 2 by 2
matrix. Its mixed-index shape operator is H^{-1} K_radial. The identity
(tr S)^2 - tr(S^2) = 2 det S converts the kinetic term into twice the
determinant of this radial shape operator.

The energy density defined below is the value required by the Hamiltonian
constraint for this prescribed metric ansatz. This does not yet solve the
momentum constraint or the spatial Einstein evolution equations, and does
not specify an independently derived matter model.
-/

/-- The uu entry of the mixed-index radial ADM curvature operator H^{-1} K. -/
noncomputable def admRadialShapeUU3D
    (a : ℝ → ℝ) (t u r : ℝ) : ℝ :=
  ((u ^ 2 + heightR (a t) u r ^ 2) *
      extrinsicCurvature3DUU a t u r
    - heightU (a t) u r * heightR (a t) u r *
      extrinsicCurvature3DUR a t u r) /
    radialGramDeterminant (a t) u r

/-- The ur entry of the mixed-index radial ADM curvature operator H^{-1} K. -/
noncomputable def admRadialShapeUR3D
    (a : ℝ → ℝ) (t u r : ℝ) : ℝ :=
  ((u ^ 2 + heightR (a t) u r ^ 2) *
      extrinsicCurvature3DUR a t u r
    - heightU (a t) u r * heightR (a t) u r *
      extrinsicCurvature3DRR a t u r) /
    radialGramDeterminant (a t) u r

/-- The ru entry of the mixed-index radial ADM curvature operator H^{-1} K. -/
noncomputable def admRadialShapeRU3D
    (a : ℝ → ℝ) (t u r : ℝ) : ℝ :=
  (-(heightU (a t) u r * heightR (a t) u r) *
      extrinsicCurvature3DUU a t u r
    + (heightU (a t) u r ^ 2 - 1) *
      extrinsicCurvature3DUR a t u r) /
    radialGramDeterminant (a t) u r

/-- The rr entry of the mixed-index radial ADM curvature operator H^{-1} K. -/
noncomputable def admRadialShapeRR3D
    (a : ℝ → ℝ) (t u r : ℝ) : ℝ :=
  (-(heightU (a t) u r * heightR (a t) u r) *
      extrinsicCurvature3DUR a t u r
    + (heightU (a t) u r ^ 2 - 1) *
      extrinsicCurvature3DRR a t u r) /
    radialGramDeterminant (a t) u r

/-- Determinant of the mixed-index radial ADM curvature operator. -/
noncomputable def admRadialShapeDeterminant3D
    (a : ℝ → ℝ) (t u r : ℝ) : ℝ :=
  admRadialShapeUU3D a t u r * admRadialShapeRR3D a t u r
    - admRadialShapeUR3D a t u r * admRadialShapeRU3D a t u r

/-- The trace of the radial ADM curvature operator is the previously
defined trace K; the angular contribution vanishes. -/
theorem extrinsicCurvature3DTrace_eq_radialShapeTrace
    (a : ℝ → ℝ) (t u r : ℝ) :
    extrinsicCurvature3DTrace a t u r =
      admRadialShapeUU3D a t u r + admRadialShapeRR3D a t u r := by
  unfold extrinsicCurvature3DTrace admRadialShapeUU3D
    admRadialShapeRR3D
  ring

/-- The determinant of the radial ADM curvature operator is
det(K_radial) / det(H). -/
theorem admRadialShapeDeterminant3D_eq_explicit
    {a : ℝ → ℝ} {t u r : ℝ}
    (ha : 1 ≤ a t) (hu : 0 < u) (hdom : 1 < a t * u ^ 2) :
    admRadialShapeDeterminant3D a t u r =
      (extrinsicCurvature3DUU a t u r *
          extrinsicCurvature3DRR a t u r
        - extrinsicCurvature3DUR a t u r ^ 2) /
        radialGramDeterminant (a t) u r := by
  have hD : radialGramDeterminant (a t) u r ≠ 0 :=
    ne_of_gt (radialGramDeterminant_pos ha hu hdom)
  unfold admRadialShapeDeterminant3D admRadialShapeUU3D
    admRadialShapeUR3D admRadialShapeRU3D admRadialShapeRR3D
  field_simp [hD]
  unfold radialGramDeterminant
  <;> ring_nf

/-- The radial kinetic combination K^2 - K_ij K^ij, with K_theta-theta
equal to zero, expressed through the four entries of H^{-1} K_radial. -/
noncomputable def admRadialKineticCombination3D
    (a : ℝ → ℝ) (t u r : ℝ) : ℝ :=
  extrinsicCurvature3DTrace a t u r ^ 2
    - (admRadialShapeUU3D a t u r ^ 2
      + 2 * admRadialShapeUR3D a t u r *
          admRadialShapeRU3D a t u r
      + admRadialShapeRR3D a t u r ^ 2)

/-- For a 2 by 2 radial shape operator, K^2 - K_ij K^ij is twice
its determinant. -/
theorem admRadialKineticCombination3D_eq_two_det
    (a : ℝ → ℝ) (t u r : ℝ) :
    admRadialKineticCombination3D a t u r =
      2 * admRadialShapeDeterminant3D a t u r := by
  unfold admRadialKineticCombination3D admRadialShapeDeterminant3D
  rw [extrinsicCurvature3DTrace_eq_radialShapeTrace]
  ring

/-- The Hamiltonian-constraint geometric scalar R^(3) + K^2 - K_ij K^ij
for the synchronous 3+1 ansatz. -/
noncomputable def admHamiltonianConstraintScalar3D
    (a : ℝ → ℝ) (t u r theta : ℝ) : ℝ :=
  spatialGaussScalar3D (a t) u r theta
    + admRadialKineticCombination3D a t u r

/-- The Hamiltonian-constraint geometric scalar using the radial
determinant shortcut. -/
theorem admHamiltonianConstraintScalar3D_eq_gauss_plus_det
    (a : ℝ → ℝ) (t u r theta : ℝ) :
    admHamiltonianConstraintScalar3D a t u r theta =
      spatialGaussScalar3D (a t) u r theta
        + 2 * admRadialShapeDeterminant3D a t u r := by
  unfold admHamiltonianConstraintScalar3D
  rw [admRadialKineticCombination3D_eq_two_det]

/-- Energy density required by the ADM Hamiltonian constraint, in
geometrized units G = c = 1. -/
noncomputable def admRequiredEnergyDensity3D
    (a : ℝ → ℝ) (t u r theta : ℝ) : ℝ :=
  admHamiltonianConstraintScalar3D a t u r theta /
    (16 * Real.pi)

/-- The required energy density satisfies the ADM Hamiltonian constraint
identically by construction. This is a constraint reconstruction, not
yet a solution of all Einstein equations. -/
theorem admRequiredEnergyDensity3D_satisfies_hamiltonian
    (a : ℝ → ℝ) (t u r theta : ℝ) :
    16 * Real.pi * admRequiredEnergyDensity3D a t u r theta =
      admHamiltonianConstraintScalar3D a t u r theta := by
  unfold admRequiredEnergyDensity3D
  field_simp [ne_of_gt Real.pi_pos]


/-! ## Static-history baseline and the sign of the required density -/

/-- With a constant parameter history a(t) = a₀, the uu ADM
extrinsic-curvature component vanishes. -/
theorem extrinsicCurvature3DUU_constHistory_eq_zero
    (a₀ t u r : ℝ) :
    extrinsicCurvature3DUU (fun _ : ℝ => a₀) t u r = 0 := by
  simp [extrinsicCurvature3DUU]

/-- With a constant parameter history, the ur ADM
extrinsic-curvature component vanishes. -/
theorem extrinsicCurvature3DUR_constHistory_eq_zero
    (a₀ t u r : ℝ) :
    extrinsicCurvature3DUR (fun _ : ℝ => a₀) t u r = 0 := by
  simp [extrinsicCurvature3DUR]

/-- With a constant parameter history, the rr ADM
extrinsic-curvature component vanishes. -/
theorem extrinsicCurvature3DRR_constHistory_eq_zero
    (a₀ t u r : ℝ) :
    extrinsicCurvature3DRR (fun _ : ℝ => a₀) t u r = 0 := by
  simp [extrinsicCurvature3DRR]

/-- The trace of the ADM extrinsic curvature also vanishes for a
constant parameter history. -/
theorem extrinsicCurvature3DTrace_constHistory_eq_zero
    (a₀ t u r : ℝ) :
    extrinsicCurvature3DTrace (fun _ : ℝ => a₀) t u r = 0 := by
  simp [extrinsicCurvature3DTrace,
    extrinsicCurvature3DUU_constHistory_eq_zero,
    extrinsicCurvature3DUR_constHistory_eq_zero,
    extrinsicCurvature3DRR_constHistory_eq_zero]

/-- A static parameter history has zero radial ADM kinetic
combination K^2 - K_ij K^ij. -/
theorem admRadialKineticCombination3D_constHistory_eq_zero
    (a₀ t u r : ℝ) :
    admRadialKineticCombination3D (fun _ : ℝ => a₀) t u r = 0 := by
  simp [admRadialKineticCombination3D, admRadialShapeUU3D,
    admRadialShapeUR3D, admRadialShapeRU3D, admRadialShapeRR3D,
    extrinsicCurvature3DTrace_constHistory_eq_zero,
    extrinsicCurvature3DUU_constHistory_eq_zero,
    extrinsicCurvature3DUR_constHistory_eq_zero,
    extrinsicCurvature3DRR_constHistory_eq_zero]

/-- For a static parameter history, the Hamiltonian-constraint scalar
reduces to the intrinsic spatial scalar curvature. -/
theorem admHamiltonianConstraintScalar3D_constHistory_eq_spatialGauss
    (a₀ t u r theta : ℝ) :
    admHamiltonianConstraintScalar3D (fun _ : ℝ => a₀) t u r theta =
      spatialGaussScalar3D a₀ u r theta := by
  unfold admHamiltonianConstraintScalar3D
  rw [admRadialKineticCombination3D_constHistory_eq_zero]
  simp

/-- For a static parameter history, the energy density required by the
Hamiltonian constraint is precisely R^(3)/(16 pi). -/
theorem admRequiredEnergyDensity3D_constHistory_eq_spatialGauss
    (a₀ t u r theta : ℝ) :
    admRequiredEnergyDensity3D (fun _ : ℝ => a₀) t u r theta =
      spatialGaussScalar3D a₀ u r theta / (16 * Real.pi) := by
  unfold admRequiredEnergyDensity3D
  rw [admHamiltonianConstraintScalar3D_constHistory_eq_spatialGauss]

/-- The sign of the constraint-reconstructed energy density is exactly
the sign of the geometric Hamiltonian-constraint scalar, since 16*pi > 0.
This is the first algebraic test needed for the weak energy condition. -/
theorem admRequiredEnergyDensity3D_nonneg_iff
    (a : ℝ → ℝ) (t u r theta : ℝ) :
    0 ≤ admRequiredEnergyDensity3D a t u r theta
      ↔ 0 ≤ admHamiltonianConstraintScalar3D a t u r theta := by
  have hden : 0 < 16 * Real.pi := by positivity
  constructor
  · intro hρ
    calc
      0 ≤ 16 * Real.pi * admRequiredEnergyDensity3D a t u r theta :=
        mul_nonneg (le_of_lt hden) hρ
      _ = admHamiltonianConstraintScalar3D a t u r theta :=
        admRequiredEnergyDensity3D_satisfies_hamiltonian a t u r theta
  · intro hH
    unfold admRequiredEnergyDensity3D
    exact div_nonneg hH (le_of_lt hden)


/-- Strict positivity of the required density is equivalent to strict
positivity of the Hamiltonian-constraint geometric scalar. -/
theorem admRequiredEnergyDensity3D_pos_iff
    (a : ℝ → ℝ) (t u r theta : ℝ) :
    0 < admRequiredEnergyDensity3D a t u r theta
      ↔ 0 < admHamiltonianConstraintScalar3D a t u r theta := by
  have hden : 0 < 16 * Real.pi := by positivity
  constructor
  · intro hρ
    calc
      0 < 16 * Real.pi * admRequiredEnergyDensity3D a t u r theta :=
        mul_pos hden hρ
      _ = admHamiltonianConstraintScalar3D a t u r theta :=
        admRequiredEnergyDensity3D_satisfies_hamiltonian a t u r theta
  · intro hH
    unfold admRequiredEnergyDensity3D
    exact div_pos hH hden

/-- Weak-energy-condition threshold in terms of the radial ADM shape
determinant: the reconstructed density is nonnegative exactly when the
radial kinetic determinant compensates at least half the negative spatial
Gauss scalar, if that scalar is negative. The equivalence itself is valid
without assuming a sign for the spatial scalar. -/
theorem admRequiredEnergyDensity3D_nonneg_iff_radialDeterminant_bound
    (a : ℝ → ℝ) (t u r theta : ℝ) :
    0 ≤ admRequiredEnergyDensity3D a t u r theta
      ↔ -(spatialGaussScalar3D (a t) u r theta) / 2
          ≤ admRadialShapeDeterminant3D a t u r := by
  rw [admRequiredEnergyDensity3D_nonneg_iff]
  rw [admHamiltonianConstraintScalar3D_eq_gauss_plus_det]
  constructor <;> intro h <;> linarith

/-- Strict weak-energy threshold for a positive reconstructed density:
the radial ADM kinetic determinant must exceed half the negative spatial
Gauss scalar. -/
theorem admRequiredEnergyDensity3D_pos_iff_radialDeterminant_bound
    (a : ℝ → ℝ) (t u r theta : ℝ) :
    0 < admRequiredEnergyDensity3D a t u r theta
      ↔ -(spatialGaussScalar3D (a t) u r theta) / 2
          < admRadialShapeDeterminant3D a t u r := by
  rw [admRequiredEnergyDensity3D_pos_iff]
  rw [admHamiltonianConstraintScalar3D_eq_gauss_plus_det]
  constructor <;> intro h <;> linarith


/-! ## A structural sign identity for the ADM kinetic term

The radial spatial metric block is the fixed background block
diag(-1, u^2) plus the rank-one matrix (F_u, F_r)^T (F_u, F_r).
Consequently its time derivative has the symmetric-product form
K_radial = (Fdot ⊗ F + F ⊗ Fdot)/2. Its determinant is a negative
square. Since the angular ADM curvature component is zero, the full
kinetic combination K^2 - K_ij K^ij is twice the determinant of
H^{-1} K_radial and is therefore nonpositive.

This is a structural property of the chosen time-dependent metric ansatz;
it is not a general property of cosmological spacetimes.
-/

/-- If F_u has time derivative v, then K_uu = F_u * v. -/
theorem extrinsicCurvature3DUU_eq_timeDerivative
    {a : ℝ → ℝ} {t u r v : ℝ}
    (hU : HasDerivAt (fun s : ℝ => heightU (a s) u r) v t) :
    extrinsicCurvature3DUU a t u r = heightU (a t) u r * v := by
  have hpow : HasDerivAt
      (fun s : ℝ => heightU (a s) u r ^ 2)
      (2 * heightU (a t) u r * v) t := by
    convert hU.pow 2 using 1 <;> ring
  have hconst : HasDerivAt (fun _ : ℝ => (1 : ℝ)) 0 t :=
    hasDerivAt_const t _
  have hdiff := hpow.sub hconst
  have hfun :
      (fun s : ℝ => heightU (a s) u r ^ 2 - 1) =
        (fun s : ℝ => heightU (a s) u r ^ 2) -
          (fun _ : ℝ => (1 : ℝ)) := by
    funext s
    rfl
  rw [← hfun] at hdiff
  have hderiv := hdiff.deriv
  unfold extrinsicCurvature3DUU
  rw [hderiv]
  ring

/-- If F_u and F_r have time derivatives v and w, then
K_ur = (v F_r + F_u w)/2. -/
theorem extrinsicCurvature3DUR_eq_timeDerivative
    {a : ℝ → ℝ} {t u r v w : ℝ}
    (hU : HasDerivAt (fun s : ℝ => heightU (a s) u r) v t)
    (hR : HasDerivAt (fun s : ℝ => heightR (a s) u r) w t) :
    extrinsicCurvature3DUR a t u r =
      (v * heightR (a t) u r + heightU (a t) u r * w) / 2 := by
  have hprod := hU.mul hR
  have hfun :
      (fun s : ℝ => heightU (a s) u r * heightR (a s) u r) =
        (fun s : ℝ => heightU (a s) u r) *
          (fun s : ℝ => heightR (a s) u r) := by
    funext s
    rfl
  rw [← hfun] at hprod
  have hderiv := hprod.deriv
  unfold extrinsicCurvature3DUR
  rw [hderiv]
  ring

/-- If F_r has time derivative w, then K_rr = F_r * w. -/
theorem extrinsicCurvature3DRR_eq_timeDerivative
    {a : ℝ → ℝ} {t u r w : ℝ}
    (hR : HasDerivAt (fun s : ℝ => heightR (a s) u r) w t) :
    extrinsicCurvature3DRR a t u r = heightR (a t) u r * w := by
  have hpow : HasDerivAt
      (fun s : ℝ => heightR (a s) u r ^ 2)
      (2 * heightR (a t) u r * w) t := by
    convert hR.pow 2 using 1 <;> ring
  have hconst : HasDerivAt (fun _ : ℝ => u ^ 2) 0 t :=
    hasDerivAt_const t _
  have hadd := hconst.add hpow
  have hfun :
      (fun s : ℝ => u ^ 2 + heightR (a s) u r ^ 2) =
        (fun _ : ℝ => u ^ 2) +
          (fun s : ℝ => heightR (a s) u r ^ 2) := by
    funext s
    rfl
  rw [← hfun] at hadd
  have hderiv := hadd.deriv
  unfold extrinsicCurvature3DRR
  rw [hderiv]
  ring

/-- The determinant of the radial ADM second fundamental form is
exactly a negative square for every differentiable time history. -/
theorem extrinsicCurvature3DRadialDeterminant_eq_negative_square
    {a : ℝ → ℝ} {t u r v w : ℝ}
    (hU : HasDerivAt (fun s : ℝ => heightU (a s) u r) v t)
    (hR : HasDerivAt (fun s : ℝ => heightR (a s) u r) w t) :
    extrinsicCurvature3DUU a t u r *
        extrinsicCurvature3DRR a t u r
      - extrinsicCurvature3DUR a t u r ^ 2 =
      -(1 / 4 : ℝ) *
        (v * heightR (a t) u r - heightU (a t) u r * w) ^ 2 := by
  rw [extrinsicCurvature3DUU_eq_timeDerivative hU,
    extrinsicCurvature3DUR_eq_timeDerivative hU hR,
    extrinsicCurvature3DRR_eq_timeDerivative hR]
  ring

/-- The determinant of the radial ADM second fundamental form is
nonpositive. -/
theorem extrinsicCurvature3DRadialDeterminant_nonpos
    {a : ℝ → ℝ} {t u r v w : ℝ}
    (hU : HasDerivAt (fun s : ℝ => heightU (a s) u r) v t)
    (hR : HasDerivAt (fun s : ℝ => heightR (a s) u r) w t) :
    extrinsicCurvature3DUU a t u r *
        extrinsicCurvature3DRR a t u r
      - extrinsicCurvature3DUR a t u r ^ 2 ≤ 0 := by
  rw [extrinsicCurvature3DRadialDeterminant_eq_negative_square hU hR]
  nlinarith [sq_nonneg
    (v * heightR (a t) u r - heightU (a t) u r * w)]

/-- The determinant of the mixed-index radial ADM curvature operator
H^{-1} K is nonpositive on the admissible interior chart. -/
theorem admRadialShapeDeterminant3D_nonpos
    {a : ℝ → ℝ} {t u r v w : ℝ}
    (ha : 1 ≤ a t) (hu : 0 < u) (hdom : 1 < a t * u ^ 2)
    (hU : HasDerivAt (fun s : ℝ => heightU (a s) u r) v t)
    (hR : HasDerivAt (fun s : ℝ => heightR (a s) u r) w t) :
    admRadialShapeDeterminant3D a t u r ≤ 0 := by
  rw [admRadialShapeDeterminant3D_eq_explicit ha hu hdom]
  exact div_nonpos_of_nonpos_of_nonneg
    (extrinsicCurvature3DRadialDeterminant_nonpos hU hR)
    (le_of_lt (radialGramDeterminant_pos ha hu hdom))

/-- The radial ADM kinetic combination K^2 - K_ij K^ij is
nonpositive for this time-dependent height ansatz. -/
theorem admRadialKineticCombination3D_nonpos
    {a : ℝ → ℝ} {t u r v w : ℝ}
    (ha : 1 ≤ a t) (hu : 0 < u) (hdom : 1 < a t * u ^ 2)
    (hU : HasDerivAt (fun s : ℝ => heightU (a s) u r) v t)
    (hR : HasDerivAt (fun s : ℝ => heightR (a s) u r) w t) :
    admRadialKineticCombination3D a t u r ≤ 0 := by
  rw [admRadialKineticCombination3D_eq_two_det]
  have hdet := admRadialShapeDeterminant3D_nonpos ha hu hdom hU hR
  linarith

/-- The Hamiltonian-constraint geometric scalar cannot exceed the
intrinsic spatial scalar curvature for this ansatz. -/
theorem admHamiltonianConstraintScalar3D_le_spatialGauss
    {a : ℝ → ℝ} {t u r theta v w : ℝ}
    (ha : 1 ≤ a t) (hu : 0 < u) (hdom : 1 < a t * u ^ 2)
    (hU : HasDerivAt (fun s : ℝ => heightU (a s) u r) v t)
    (hR : HasDerivAt (fun s : ℝ => heightR (a s) u r) w t) :
    admHamiltonianConstraintScalar3D a t u r theta
      ≤ spatialGaussScalar3D (a t) u r theta := by
  unfold admHamiltonianConstraintScalar3D
  have hkin := admRadialKineticCombination3D_nonpos ha hu hdom hU hR
  linarith

/-- Whenever the intrinsic spatial scalar curvature is negative at a
point, every differentiable parameter history in this ansatz requires
negative energy density at that point. The time-dependent radial kinetic
term cannot repair the weak-energy-condition violation there. -/
theorem admRequiredEnergyDensity3D_neg_of_spatialGauss_neg
    {a : ℝ → ℝ} {t u r theta v w : ℝ}
    (ha : 1 ≤ a t) (hu : 0 < u) (hdom : 1 < a t * u ^ 2)
    (hU : HasDerivAt (fun s : ℝ => heightU (a s) u r) v t)
    (hR : HasDerivAt (fun s : ℝ => heightR (a s) u r) w t)
    (hGauss : spatialGaussScalar3D (a t) u r theta < 0) :
    admRequiredEnergyDensity3D a t u r theta < 0 := by
  have hconstraint :=
    admHamiltonianConstraintScalar3D_le_spatialGauss
      (theta := theta) ha hu hdom hU hR
  have hden : 0 < 16 * Real.pi := by positivity
  have hnegative :
      admHamiltonianConstraintScalar3D a t u r theta /
          (16 * Real.pi) < 0 := by
    apply (div_lt_iff₀ hden).2
    simpa using lt_of_le_of_lt hconstraint hGauss
  simpa [admRequiredEnergyDensity3D] using hnegative


/-! ## A concrete negative-curvature point

The following point is on the physical three-dimensional spatial chart:
(a,u,r,theta) = (2,2,1,0).  Its scalar curvature is proved strictly
negative using rational bounds on the profile radicals and on exp(-4).
The proof uses the Gauss-equation expression already defined above.
-/

/-- At (a,u,r) = (2,2,1), the radial profile data satisfy the following
strict rational bounds. -/
theorem sampleProfileData_bounds :
    (14 / 5 : ℝ) < curveProfile 2 2
      ∧ curveProfile 2 2 < 281 / 100
      ∧ (7 / 5 : ℝ) < Real.sqrt 2
      ∧ Real.sqrt 2 < 283 / 200
      ∧ (36 / 25 : ℝ) < profileDerivative 2 2
      ∧ profileDerivative 2 2 < 73 / 50
      ∧ (1 / 40 : ℝ) < slopeExcess 2 2
      ∧ slopeExcess 2 2 < 3 / 50
      ∧ profileDerivativeSecond 2 2 < -(3 / 50) := by
  have hcpPos : 0 < curveProfile 2 2 := by
    unfold curveProfile
    apply Real.sqrt_pos.2
    norm_num
  have hcpSq : curveProfile 2 2 ^ 2 = (63 / 8 : ℝ) := by
    unfold curveProfile
    rw [Real.sq_sqrt]
    norm_num
    positivity
  have hsqrtSq : (Real.sqrt 2) ^ 2 = 2 := by
    exact Real.sq_sqrt (by norm_num)
  have hcpLo : (14 / 5 : ℝ) < curveProfile 2 2 := by
    nlinarith [hcpSq, hcpPos]
  have hcpHi : curveProfile 2 2 < (281 / 100 : ℝ) := by
    nlinarith [hcpSq, hcpPos]
  have hsqrtLo : (7 / 5 : ℝ) < Real.sqrt 2 := by
    nlinarith [hsqrtSq, Real.sqrt_nonneg (2 : ℝ)]
  have hsqrtHi : Real.sqrt 2 < (283 / 200 : ℝ) := by
    nlinarith [hsqrtSq, Real.sqrt_nonneg (2 : ℝ)]
  have hpdEq :
      profileDerivative 2 2 =
        (65 / 16 : ℝ) / curveProfile 2 2 := by
    unfold profileDerivative
    norm_num
  have hpdLo : (36 / 25 : ℝ) < profileDerivative 2 2 := by
    rw [hpdEq]
    apply (lt_div_iff₀ hcpPos).2
    nlinarith
  have hpdHi : profileDerivative 2 2 < (73 / 50 : ℝ) := by
    rw [hpdEq]
    apply (div_lt_iff₀ hcpPos).2
    nlinarith
  have hkLo : (1 / 40 : ℝ) < slopeExcess 2 2 := by
    unfold slopeExcess
    nlinarith
  have hkHi : slopeExcess 2 2 < (3 / 50 : ℝ) := by
    unfold slopeExcess
    nlinarith
  have hp2Eq :
      profileDerivativeSecond 2 2 =
        ((61 / 32 : ℝ) * curveProfile 2 2
          - (65 / 16 : ℝ) * profileDerivative 2 2) /
          curveProfile 2 2 ^ 2 := by
    unfold profileDerivativeSecond
    norm_num
  have hp2Hi :
      profileDerivativeSecond 2 2 < -(3 / 50 : ℝ) := by
    rw [hp2Eq]
    apply (div_lt_iff₀ (pow_pos hcpPos 2)).2
    nlinarith [hcpHi, hpdLo, hcpPos]
  exact ⟨hcpLo, hcpHi, hsqrtLo, hsqrtHi, hpdLo, hpdHi,
    hkLo, hkHi, hp2Hi⟩

/-- The Gaussian taper at the sample point is at most 1/16. -/
theorem sampleTaperWeight_le :
    taperWeight 2 1 ≤ (1 / 16 : ℝ) := by
  have he : (2 : ℝ) ≤ Real.exp 1 := by
    have h := Real.add_one_le_exp (1 : ℝ)
    linarith
  have he2 : Real.exp 2 = Real.exp 1 ^ 2 := by
    calc
      Real.exp 2 = Real.exp (1 + 1) := by congr 1 <;> norm_num
      _ = Real.exp 1 * Real.exp 1 := Real.exp_add 1 1
      _ = Real.exp 1 ^ 2 := by ring
  have he4 : Real.exp 4 = Real.exp 1 ^ 4 := by
    calc
      Real.exp 4 = Real.exp (2 + 2) := by congr 1 <;> norm_num
      _ = Real.exp 2 * Real.exp 2 := Real.exp_add 2 2
      _ = Real.exp 1 ^ 2 * Real.exp 1 ^ 2 := by rw [he2]
      _ = Real.exp 1 ^ 4 := by ring
  have heSq : (4 : ℝ) ≤ Real.exp 1 ^ 2 := by
    nlinarith [sq_nonneg (Real.exp 1 - 2)]
  have heFourth : (16 : ℝ) ≤ Real.exp 1 ^ 4 := by
    nlinarith [sq_nonneg (Real.exp 1 ^ 2 - 4)]
  have he4Lower : (16 : ℝ) ≤ Real.exp 4 := by
    rw [he4]
    exact heFourth
  unfold taperWeight taperArgument
  rw [show -(2 * 1 : ℝ) ^ 2 = (-4 : ℝ) by norm_num]
  change Real.exp (-4) ≤ (1 / 16 : ℝ)
  rw [Real.exp_neg]
  simpa [one_div] using
    (one_div_le_one_div_of_le (by norm_num : (0 : ℝ) < 16) he4Lower)

/-- The radial logarithmic derivative of the angular hyperbolic factor
satisfies cosh(1) < 2 sinh(1). -/
theorem sampleCosh_lt_twoSinh :
    Real.cosh 1 < 2 * Real.sinh 1 := by
  have he : (2 : ℝ) ≤ Real.exp 1 := by
    have h := Real.add_one_le_exp (1 : ℝ)
    linarith
  have hemPos : 0 < Real.exp (-1) := Real.exp_pos _
  have hemul : Real.exp 1 * Real.exp (-1) = 1 := by
    rw [← Real.exp_add]
    norm_num
  have hemLe : Real.exp (-1) ≤ (1 / 2 : ℝ) := by
    have hmul :=
      mul_le_mul_of_nonneg_right he (le_of_lt hemPos)
    rw [hemul] at hmul
    nlinarith
  rw [Real.cosh_eq, Real.sinh_eq]
  nlinarith [he, hemLe]

set_option maxHeartbeats 1000000 in
/-- At the sample point, the intrinsic spatial Gauss scalar is strictly
negative.  The resulting sign of the ADM energy density for a time history
that reaches a(t) = 2 is stated explicitly in the corollary below. -/
theorem spatialGaussScalar3D_sample_negative :
    spatialGaussScalar3D 2 2 1 0 < 0 := by
  obtain ⟨hcpLo, hcpHi, hsqrtLo, hsqrtHi, hpdLo, hpdHi,
      hkLo, hkHi, hp2Hi⟩ := sampleProfileData_bounds
  let g : ℝ := profileGap 2 2
  let k : ℝ := slopeExcess 2 2
  let p2 : ℝ := profileDerivativeSecond 2 2
  let w : ℝ := taperWeight 2 1
  let hu : ℝ := heightU 2 2 1
  let hr : ℝ := heightR 2 2 1
  let n : ℝ := spatialEmbeddingNormalHeight 2 2 1
  let A : ℝ := p2 - 14 * g - 8 * k
  let B : ℝ := 4 * (-7 * g - 2 * k)
  let C : ℝ := -2 * hu - 56 * g * w
  have hgPos : 0 < g := by
    dsimp [g]
    exact profileGap_pos (by norm_num) (by norm_num) (by norm_num)
  have hgHi : g < (3 / 100 : ℝ) := by
    dsimp [g]
    unfold profileGap asymptoticProfile
    nlinarith
  have hkPos : 0 < k := by
    dsimp [k]
    exact slopeExcess_pos (by norm_num) (by norm_num) (by norm_num)
  have hwPos : 0 < w := by
    dsimp [w]
    exact taperWeight_pos 2 1
  have hwLe : w ≤ (1 / 16 : ℝ) := by
    dsimp [w]
    exact sampleTaperWeight_le
  have hri : radialIncrement 2 2 1 = k + 4 * g := by
    dsimp [radialIncrement, taperArgument, g, k]
    norm_num
    <;> ring
  have hhu : heightU 2 2 1 = Real.sqrt 2 + w * (k + 4 * g) := by
    unfold heightU
    rw [hri]
  have hhr : heightR 2 2 1 = 8 * g * w := by
    dsimp [heightR, taperArgument, g, w]
    ring
  have hhuLower : Real.sqrt 2 < hu := by
    change Real.sqrt 2 < heightU 2 2 1
    rw [hhu]
    have hsum : 0 < k + 4 * g := by positivity
    nlinarith [mul_pos hwPos hsum]
  have hhuHi : hu < (3 / 2 : ℝ) := by
    change heightU 2 2 1 < (3 / 2 : ℝ)
    rw [hhu]
    have hsum : k + 4 * g < (9 / 50 : ℝ) := by
      nlinarith [hkHi, hgHi]
    have hsumPos : 0 < k + 4 * g := by positivity
    have hproduct :
        w * (k + 4 * g) ≤ (1 / 16 : ℝ) * (9 / 50 : ℝ) := by
      calc
        w * (k + 4 * g) ≤ (1 / 16 : ℝ) * (k + 4 * g) :=
          mul_le_mul_of_nonneg_right hwLe hsumPos.le
        _ ≤ (1 / 16 : ℝ) * (9 / 50 : ℝ) :=
          mul_le_mul_of_nonneg_left (le_of_lt hsum) (by norm_num)
    nlinarith [hproduct, hsqrtHi]
  have hhrPos : 0 < hr := by
    change 0 < heightR 2 2 1
    rw [hhr]
    positivity
  have hhrHi : hr < (3 / 200 : ℝ) := by
    change heightR 2 2 1 < (3 / 200 : ℝ)
    rw [hhr]
    nlinarith [hgHi, hwLe]
  have hA : A < -(3 / 50 : ℝ) := by
    dsimp [A]
    nlinarith [hp2Hi, hgPos, hkPos]
  have hB : -(33 / 25 : ℝ) < B ∧ B < 0 := by
    constructor
    · dsimp [B]
      nlinarith [hgHi, hkHi]
    · dsimp [B]
      nlinarith [hgPos, hkPos]
  have hC : C < -(14 / 5 : ℝ) := by
    dsimp [C]
    nlinarith [hsqrtLo, hhuLower, hwPos, hgPos]
  have hhuu : heightUU 2 2 1 = w * A := by
    unfold heightUU
    norm_num1
    change (-4 * taperWeight 2 1) * radialIncrement 2 2 1
        + taperWeight 2 1 *
          (profileDerivativeSecond 2 2
            + 2 * (profileGap 2 2 - 2 * slopeExcess 2 2)) =
        taperWeight 2 1 *
          (profileDerivativeSecond 2 2 - 14 * profileGap 2 2
            - 8 * slopeExcess 2 2)
    rw [hri]
    ring
  have hBuu :
      spatialSecondFundamentalForm3DUU 2 2 1 0 = n * (w * A) := by
    rw [spatialSecondFundamentalForm3DUU_eq, hhuu]
  have hBur :
      spatialSecondFundamentalForm3DUR 2 2 1 0 = n * (w * B) := by
    rw [spatialSecondFundamentalForm3DUR_eq
      (by norm_num) (by norm_num) (by norm_num)]
    change n * (2 * 2 * 1 * w *
      (g * (1 - 2 * 2 ^ 2 * 1 ^ 2) - 2 * k)) =
        n * (w * B)
    dsimp [B]
    ring
  have hBrr :
      spatialSecondFundamentalForm3DRR 2 2 1 0 = n * C := by
    rw [spatialSecondFundamentalForm3DRR_eq
      (by norm_num) (by norm_num) (by norm_num)]
    change n * (2 * 2 ^ 2 * g * w *
      (1 - 2 * (2 * 1) ^ 2) - 2 * hu) = n * C
    dsimp [C]
    ring
  have hDPos : 0 < radialGramDeterminant 2 2 1 :=
    radialGramDeterminant_pos (by norm_num) (by norm_num) (by norm_num)
  have hnPos : 0 < n := by
    dsimp [n, spatialEmbeddingNormalHeight]
    exact div_pos (by norm_num) (Real.sqrt_pos.2 hDPos)
  have hAabs : (3 / 50 : ℝ) < -A := by linarith
  have hBsq : B ^ 2 < (33 / 25 : ℝ) ^ 2 := by
    rcases hB with ⟨hBlo, hBneg⟩
    nlinarith
  have hwbSq : w * B ^ 2 < (1089 / 10000 : ℝ) := by
    have hmul : w * B ^ 2 < w * (33 / 25 : ℝ) ^ 2 :=
      mul_lt_mul_of_pos_left hBsq hwPos
    have hupper :
        w * (33 / 25 : ℝ) ^ 2 ≤
          (1 / 16 : ℝ) * (33 / 25 : ℝ) ^ 2 :=
      mul_le_mul_of_nonneg_right hwLe (sq_nonneg (33 / 25 : ℝ))
    nlinarith
  have hAC : (21 / 125 : ℝ) < A * C := by
    have hA' : (3 / 50 : ℝ) < -A := by linarith
    have hC' : (14 / 5 : ℝ) < -C := by linarith
    have h1 : (3 / 50 : ℝ) * (14 / 5 : ℝ)
        < (-A) * (14 / 5 : ℝ) :=
      mul_lt_mul_of_pos_right hA' (by norm_num)
    have h2 : (-A) * (14 / 5 : ℝ) < (-A) * (-C) :=
      mul_lt_mul_of_pos_left hC' (by linarith)
    nlinarith [h1, h2]
  have hdetBPos :
      0 < spatialSecondFundamentalForm3DUU 2 2 1 0 *
          spatialSecondFundamentalForm3DRR 2 2 1 0
        - spatialSecondFundamentalForm3DUR 2 2 1 0 ^ 2 := by
    rw [hBuu, hBur, hBrr]
    have hsmall : w * B ^ 2 < (1089 / 10000 : ℝ) := hwbSq
    have hlarge : (21 / 125 : ℝ) < A * C := hAC
    have hrat : (1089 / 10000 : ℝ) < (21 / 125 : ℝ) := by norm_num
    have hcore : 0 < A * C - w * B ^ 2 := by nlinarith
    calc
      n * (w * A) * (n * C) - (n * (w * B)) ^ 2
          = n ^ 2 * w * (A * C - w * B ^ 2) := by ring
      _ > 0 := by positivity
  have hRadialDetPos :
      0 < spatialGaussRadialDeterminant3D 2 2 1 0 := by
    rw [spatialGaussRadialDeterminant3D_eq_explicit
      (by norm_num) (by norm_num) (by norm_num)]
    exact div_pos hdetBPos hDPos
  let E : ℝ :=
    (4 + hr ^ 2) * (w * A)
      - 2 * hu * hr * (w * B) + (hu ^ 2 - 1) * C
  have hFirst : (4 + hr ^ 2) * (w * A) ≤ 0 := by
    have hAnonpos : A ≤ 0 := by linarith [hA]
    have hwA : w * A ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos hwPos.le hAnonpos
    exact mul_nonpos_of_nonneg_of_nonpos (by positivity) hwA
  have hsqrtSq : (Real.sqrt 2) ^ 2 = 2 :=
    Real.sq_sqrt (by norm_num)
  have hH11 : 1 ≤ hu ^ 2 - 1 := by
    nlinarith [hhuLower, hsqrtSq]
  have hLast : (hu ^ 2 - 1) * C ≤ C := by
    have hCnonpos : C ≤ 0 := by linarith [hC]
    calc
      (hu ^ 2 - 1) * C ≤ 1 * C :=
        mul_le_mul_of_nonpos_right hH11 hCnonpos
      _ = C := by ring
  have hcrossBound :
      -2 * hu * hr * (w * B) < (3 / 50 : ℝ) := by
    have hnegB : 0 < -B := by linarith [hB.2]
    have hwBpos : 0 < w * (-B) := mul_pos hwPos hnegB
    have hwBbound :
        w * (-B) ≤ (1 / 16 : ℝ) * (33 / 25 : ℝ) := by
      have hBabs : -B ≤ (33 / 25 : ℝ) := by linarith [hB.1]
      calc
        w * (-B) ≤ (1 / 16 : ℝ) * (-B) :=
          mul_le_mul_of_nonneg_right hwLe (le_of_lt hnegB)
        _ ≤ (1 / 16 : ℝ) * (33 / 25 : ℝ) :=
          mul_le_mul_of_nonneg_left hBabs (by norm_num)
    have hhrwB :
        hr * (w * (-B)) ≤
          (3 / 200 : ℝ) * ((1 / 16 : ℝ) * (33 / 25 : ℝ)) := by
      exact mul_le_mul hhrHi.le hwBbound hwBpos.le (by norm_num)
    have htwoHu : 2 * hu < 3 := by linarith [hhuHi]
    have hprod :
        2 * hu * hr * (w * (-B)) <
          3 * ((3 / 200 : ℝ) * ((1 / 16 : ℝ) * (33 / 25 : ℝ))) := by
      calc
        2 * hu * hr * (w * (-B))
            = (2 * hu) * (hr * (w * (-B))) := by ring
        _ < 3 * (hr * (w * (-B))) :=
          mul_lt_mul_of_pos_right htwoHu (mul_pos hhrPos hwBpos)
        _ ≤ 3 * ((3 / 200 : ℝ) * ((1 / 16 : ℝ) * (33 / 25 : ℝ))) :=
          mul_le_mul_of_nonneg_left hhrwB (by norm_num)
    have htarget :
        -2 * hu * hr * (w * B) = 2 * hu * hr * (w * (-B)) := by ring
    rw [htarget]
    calc
      2 * hu * hr * (w * (-B))
          < 3 * ((3 / 200 : ℝ) * ((1 / 16 : ℝ) * (33 / 25 : ℝ))) := hprod
      _ < (3 / 50 : ℝ) := by norm_num
  have hENeg : E < 0 := by
    dsimp [E]
    linarith [hFirst, hLast, hcrossBound, hC]
  have hTraceNeg :
      spatialGaussRadialTrace3D 2 2 1 0 < 0 := by
    rw [spatialGaussRadialTrace3D_eq_explicit 2 2 1 0,
      hBuu, hBur, hBrr]
    have hnum :
        (2 ^ 2 + heightR 2 2 1 ^ 2) * (n * (w * A))
          - 2 * heightU 2 2 1 * heightR 2 2 1 * (n * (w * B))
          + (heightU 2 2 1 ^ 2 - 1) * (n * C) = n * E := by
      dsimp [E, hu, hr]
      ring
    rw [hnum]
    apply (div_lt_iff₀ hDPos).2
    simpa using (mul_neg_of_pos_of_neg hnPos hENeg)
  have hcoshSinh : Real.cosh 1 < 2 * Real.sinh 1 :=
    sampleCosh_lt_twoSinh
  have hsinhPos : 0 < Real.sinh 1 :=
    Real.sinh_pos_iff.mpr (by norm_num)
  have hradPos : 0 < spatialEmbeddingNormalRadial 2 2 1 := by
    unfold spatialEmbeddingNormalRadial
    have hcoeff : (14 / 5 : ℝ) < 2 * hu := by
      nlinarith [hhuLower, hsqrtLo]
    have hcross1 :
        hr * Real.cosh 1 < 2 * hr * Real.sinh 1 := by
      calc
        hr * Real.cosh 1 < hr * (2 * Real.sinh 1) :=
          mul_lt_mul_of_pos_left hcoshSinh hhrPos
        _ = 2 * hr * Real.sinh 1 := by ring
    have hcross2 :
        2 * hr * Real.sinh 1 <
          (3 / 100 : ℝ) * Real.sinh 1 := by
      have hh : 2 * hr < (3 / 100 : ℝ) := by linarith [hhrHi]
      exact mul_lt_mul_of_pos_right hh hsinhPos
    have hbase :
        (3 / 100 : ℝ) * Real.sinh 1 <
          2 * hu * Real.sinh 1 := by
      exact mul_lt_mul_of_pos_right
        (by linarith [hcoeff]) hsinhPos
    have hnum :
        0 < 2 * hu * Real.sinh 1 - hr * Real.cosh 1 := by
      linarith
    exact div_pos hnum (Real.sqrt_pos.2 hDPos)
  have hLambdaNeg :
      spatialGaussAngularPrincipalCurvature3D 2 2 1 0 < 0 := by
    unfold spatialGaussAngularPrincipalCurvature3D
    rw [spatialSecondFundamentalForm3DThetaTheta_eq]
    have hnum :
        -(2 * Real.sinh 1) *
          spatialEmbeddingNormalRadial 2 2 1 < 0 := by
      have htwoSinh : 0 < 2 * Real.sinh 1 :=
        mul_pos (by norm_num) hsinhPos
      calc
        -(2 * Real.sinh 1) * spatialEmbeddingNormalRadial 2 2 1
            = -((2 * Real.sinh 1) * spatialEmbeddingNormalRadial 2 2 1) := by ring
        _ < 0 := neg_lt_zero.mpr (mul_pos htwoSinh hradPos)
    have hden : 0 < (2 * Real.sinh 1) ^ 2 := by
      positivity
    apply (div_lt_iff₀ hden).2
    simpa using hnum
  unfold spatialGaussScalar3D
  have hproduct :
      0 < spatialGaussAngularPrincipalCurvature3D 2 2 1 0 *
        spatialGaussRadialTrace3D 2 2 1 0 :=
    mul_pos_of_neg_of_neg hLambdaNeg hTraceNeg
  linarith [hRadialDetPos, hproduct]


/-- At the worked sample point the spatial scalar is negative, so the
actual embedded-slice kinetic combination is strictly positive and
cancels it in the Hamiltonian constraint. -/
theorem movingEmbeddingExtrinsicCompensation3D_sample_pos :
    0 < spatialEmbeddingShapeTrace3D 2 2 1 0 ^ 2
      - spatialEmbeddingShapeNormSquared3D 2 2 1 0 := by
  rw [movingEmbeddingExtrinsicCompensation3D_eq_negSpatialScalar]
  exact neg_pos.mpr spatialGaussScalar3D_sample_negative


/-- At every time slice where the parameter history reaches a(t) = 2,
the synchronous height-driven ADM ansatz requires negative energy density
at the sample spatial point (u,r,theta) = (2,1,0).  The time derivatives
are stated explicitly; the sign follows because the ADM kinetic term for
this ansatz is nonpositive and the intrinsic spatial scalar is negative. -/
theorem admRequiredEnergyDensity3D_sample_negative
    {a : ℝ → ℝ} {t v w : ℝ}
    (ha : a t = 2)
    (hU : HasDerivAt (fun s : ℝ => heightU (a s) 2 1) v t)
    (hR : HasDerivAt (fun s : ℝ => heightR (a s) 2 1) w t) :
    admRequiredEnergyDensity3D a t 2 1 0 < 0 := by
  have hGauss : spatialGaussScalar3D (a t) 2 1 0 < 0 := by
    rw [ha]
    exact spatialGaussScalar3D_sample_negative
  exact admRequiredEnergyDensity3D_neg_of_spatialGauss_neg
    (by rw [ha]; norm_num)
    (by norm_num)
    (by rw [ha]; norm_num)
    hU hR hGauss


end CosmologicalModel.CurveGeneratedHyperbolic
