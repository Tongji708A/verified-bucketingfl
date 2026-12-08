import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace VerifiedBucketingFL.BucketHeterogeneityVarianceReduction

/-- Karimireddy–He–Jaggi (ICLR 2022): averaging `s` independent client vectors
divides heterogeneity variance `zeta2` by the bucket size. -/
theorem bucket_mean_variance_divides_by_bucket_size_s (s zeta2 : ℝ) (hs : s ≠ 0) :
    (s * zeta2) / (s ^ 2) = zeta2 / s := by
  field_simp [hs]

/-- A bucket larger than one client strictly contracts positive heterogeneity variance. -/
theorem bucket_size_gt_one_strictly_reduces_heterogeneity_variance (s zeta2 : ℝ)
    (hs : 1 < s) (hz : 0 < zeta2) : zeta2 / s < zeta2 :=
  div_lt_self hz hs

/-- The `1 / s` bucket-mean variance lies strictly below the single-client heterogeneity. -/
theorem bucket_mean_heterogeneity_strictly_below_client_variance (s zeta2 : ℝ)
    (hs : 1 < s) (hz : 0 < zeta2) : (s * zeta2) / (s ^ 2) < zeta2 := by
  have hs0 : s ≠ 0 := by linarith
  rw [bucket_mean_variance_divides_by_bucket_size_s s zeta2 hs0]
  exact bucket_size_gt_one_strictly_reduces_heterogeneity_variance s zeta2 hs hz

end VerifiedBucketingFL.BucketHeterogeneityVarianceReduction
