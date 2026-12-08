import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.NormNum

namespace VerifiedBucketingFL.BucketingFLSoundnessExtractor

/-- Clean non-IID sample `[0, 0, 3]`: the coordinatewise median `0` is not the true mean. -/
theorem unbucketed_clean_non_iid_median_misses_true_mean :
    (0 : ℚ) ≠ (0 + 0 + 3) / 3 := by
  norm_num

/-- Concrete bucket count for the over-bucketing parameters: `6 / 3 = 2`. -/
lemma over_large_bucket_s3_count : (6 : ℕ) / 3 = 2 := by
  decide

/-- Over-bucketing `s = 3`, `n = 6`, `f = 1`: bucket count `B = n / s` fails `2 * f < B`. -/
theorem over_large_bucket_s3_violates_strict_minority :
    let n : ℕ := 6
    let s : ℕ := 3
    let f : ℕ := 1
    let B := n / s
    ¬ (2 * f < B) := by
  decide

end VerifiedBucketingFL.BucketingFLSoundnessExtractor
