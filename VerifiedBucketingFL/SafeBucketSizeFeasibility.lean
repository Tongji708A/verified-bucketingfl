import Mathlib.Tactic.Linarith

namespace VerifiedBucketingFL.SafeBucketSizeFeasibility

/-- A positive natural multiplier preserves a strict inequality. -/
lemma mul_pos_strict_mono_left (s a b : ℕ) (hs : 0 < s) (h : s * a < s * b) : a < b := by
  have _ : 0 < s := hs
  nlinarith

/-- `2 * s * f < B * s` is the same comparison after regrouping the factors. -/
lemma two_s_f_lt_b_times_s_regroup (B s f : ℕ) (h : 2 * s * f < B * s) :
    s * (2 * f) < s * B := by
  nlinarith

/-- Under `2 * s * f < B * s` with a positive bucket size, the corrupted-client
count is a strict minority of the bucket count. -/
theorem two_s_f_lt_b_times_s_implies_corrupted_buckets_strict_minority
    (B s f : ℕ) (hs : 0 < s) (h : 2 * s * f < B * s) : 2 * f < B := by
  have _ : 0 < s := hs
  nlinarith

end VerifiedBucketingFL.SafeBucketSizeFeasibility
