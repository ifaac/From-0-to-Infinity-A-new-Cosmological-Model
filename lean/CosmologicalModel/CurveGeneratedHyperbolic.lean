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
    convert hbase.sub hinv using 1 <;>
      simp only [one_div] <;>
      field_simp [ne_of_gt ha, ne_of_gt hu] <;> ring
  have hsqrt := HasDerivAt.sqrt hrad (ne_of_gt hradpos)
  change HasDerivAt
    (fun z : ℝ => Real.sqrt (a * z ^ 2 - 1 / (a * z ^ 2)))
    (profileDerivative a u) u
  convert hsqrt using 1
  · rfl
  · unfold profileDerivative
    field_simp [ne_of_gt ha, ne_of_gt hu, ne_of_gt hradpos]
    <;> ring

/-- The gap between the asymptotic line and the original profile is differentiable. -/
theorem profileGap_hasDerivAt {a u : ℝ}
    (ha : 0 < a) (hu : 0 < u) (hdom : 1 < a * u ^ 2) :
    HasDerivAt (profileGap a) (-slopeExcess a u) u := by
  have hlinear :
      HasDerivAt (asymptoticProfile a) (Real.sqrt a) u := by
    change HasDerivAt (fun z : ℝ => Real.sqrt a * z) (Real.sqrt a) u
    convert (hasDerivAt_id u).const_mul (Real.sqrt a) using 1 <;> ring
  have hcurve := curveProfile_hasDerivAt ha hu hdom
  unfold profileGap
  convert hlinear.sub hcurve using 1
  · rfl
  · unfold slopeExcess
    ring


/-- The Gaussian taper derivative with respect to hyperbolic radius. -/
theorem taperWeight_hasDerivAt_r (u r : ℝ) :
    HasDerivAt (taperWeight u)
      (-2 * u ^ 2 * r * taperWeight u r) r := by
  have hlinear : HasDerivAt (fun s : ℝ => u * s) u r := by
    convert (hasDerivAt_id r).const_mul u using 1 <;> ring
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
    convert (hasDerivAt_id u).mul_const r using 1 <;> ring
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
  · rfl
  · unfold heightR taperArgument
    simp [taperWeight, taperArgument]
    <;> ring

/-- The actual partial derivative of the immersion height in the meridian direction. -/
theorem surfaceHeight_hasDerivAt_u {a u r : ℝ}
    (ha : 0 < a) (hu : 0 < u) (hdom : 1 < a * u ^ 2) :
    HasDerivAt (fun s : ℝ => surfaceHeight a s r)
      (heightU a u r) u := by
  have hlinear :
      HasDerivAt (asymptoticProfile a) (Real.sqrt a) u := by
    change HasDerivAt (fun s : ℝ => Real.sqrt a * s) (Real.sqrt a) u
    convert (hasDerivAt_id u).const_mul (Real.sqrt a) using 1 <;> ring
  have hgap := profileGap_hasDerivAt ha hu hdom
  have hweight := taperWeight_hasDerivAt_u u r
  have hproduct := hgap.mul hweight
  have hheight := hlinear.sub hproduct
  convert hheight using 1
  · rfl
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

end CosmologicalModel.CurveGeneratedHyperbolic
