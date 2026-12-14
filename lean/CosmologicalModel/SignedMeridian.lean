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

end CosmologicalModel.SignedMeridian
