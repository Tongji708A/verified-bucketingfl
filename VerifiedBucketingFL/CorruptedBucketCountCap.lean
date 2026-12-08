import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

namespace VerifiedBucketingFL.CorruptedBucketCountCap

/-- Byzantine bucket-fraction amplification: dividing the corrupted-client count
`f` by the per-bucket population `n / s` scales that fraction linearly in the
bucket size `s`. -/
theorem corrupted_bucket_fraction_scales_linearly_with_s (f n s : ℝ) (hn : n ≠ 0) (hs : s ≠ 0) :
    f / (n / s) = s * (f / n) := by
  field_simp [hn, hs]

/-- Multiplying the amplified bucket fraction by the per-bucket population
recovers the corrupted-client count. -/
theorem amplified_fraction_times_bucket_population (f n s : ℝ) (hn : n ≠ 0) (hs : s ≠ 0) :
    (f / (n / s)) * (n / s) = f := by
  field_simp [hn, hs]

/-- Dividing the linearly scaled fraction by the bucket size recovers the
client-level corruption fraction. -/
theorem linear_scale_recovers_client_fraction (f n s : ℝ) (hn : n ≠ 0) (hs : s ≠ 0) :
    (s * (f / n)) / s = f / n := by
  field_simp [hn, hs]

end VerifiedBucketingFL.CorruptedBucketCountCap
