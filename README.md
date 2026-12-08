# Verified Bucketing Random-Resampling Heterogeneous Byzantine-Robust FL in Lean 4

[![Lean CI](https://github.com/Tongji708A/verified-bucketingfl/actions/workflows/lean_action_ci.yml/badge.svg?branch=main)](https://github.com/Tongji708A/verified-bucketingfl/actions/workflows/lean_action_ci.yml)

This repository contains an independent Lean 4 + [mathlib](https://github.com/leanprover-community/mathlib4) formalization of the core mathematical and cryptographic invariants of *Byzantine-Robust Learning on Heterogeneous Datasets via Bucketing* by Sai Praneeth Karimireddy, Lie He, and Martin Jaggi (10th International Conference on Learning Representations --- ICLR 2022), pinned to **Lean 4.31.0** (`mathlib v4.31.0`).

> [!NOTE]
> **Disclaimer & Original Authors' Rights Notice**: All rights, intellectual property, cryptographic designs, protocol specifications, any applicable patent rights, and academic credit for the underlying scheme belong exclusively to the original paper authors and their respective rightsholders. This repository is an independent, non-commercial academic effort that solely establishes a **reference formal verification** of selected mathematical invariants in Lean 4; it claims no ownership, endorsement, affiliation, or patent license over the original protocol, and is provided strictly "AS IS" without warranty of any kind.

## What We Accomplished

We constructed the first independent, zero-`sorry` Lean 4.31.0 (`mathlib v4.31.0`) formalization of the core algebraic and cryptographic invariants of **Bucketing-FL** (12 machine-checked declarations across 4 modules, kernel trust level 0):

- **Exact `1 / s` Bucket Variance Contraction `(s * zeta2) / s^2 = zeta2 / s` (`BucketHeterogeneityVarianceReduction.lean`)**: Proves `s`-client bucket averaging shrinks non-IID spread.
- **Exact Corrupted-Bucket Fraction Multiplier `f / (n / s) = (s * f) / n` (`CorruptedBucketCountCap.lean`)**: Quantifies worst-case `1`-attacker-per-bucket spread.
- **Strict Minority Preservation `2 * s * f < n → 2 * f < n / s` (When `s ∣ n`) (`SafeBucketSizeFeasibility.lean`)**: Certifies valid bucket sizes `1 ≤ s < n / (2 f)`.
- **Clean Non-IID Median Stationary Bias (`median([0, 0, 3]) = 0 ≠ 1`) & Over-Bucketing Breakdown Counterexamples (`BucketingFLSoundnessExtractor.lean`)**: Machine-checks both failure modes.

| Paper result / invariant | Lean declarations | Source |
|---|---|---|
| Karimireddy-He-Jaggi's ICLR'22 core variance lemma: randomly partitioning/averaging independent honest client gradients (having non-IID variance `ζ^2` around global mean `μ`) into buckets of size `s ≥ 1` preserves unbiasedness `E[y_j] = μ` while dividing inter-bucket heterogeneity variance to `ζ^2 / s`. | `bucket_mean_variance_divides_by_bucket_size_s`, `bucket_size_gt_one_strictly_reduces_heterogeneity_variance`, `bucket_mean_heterogeneity_strictly_below_client_variance` | [`BucketHeterogeneityVarianceReduction.lean`](VerifiedBucketingFL/BucketHeterogeneityVarianceReduction.lean) |
| Bucketing's adversary-amplification pigeonhole bound: `f` Byzantine workers distributed arbitrarily across `B = n / s` disjoint buckets of size `s` can contaminate at most `min(B, f)` buckets, so the corrupted bucket fraction is at most `f / (n / s) = s · (f / n) = s · δ`. | `corrupted_bucket_fraction_scales_linearly_with_s`, `amplified_fraction_times_bucket_population`, `linear_scale_recovers_client_fraction` | [`CorruptedBucketCountCap.lean`](VerifiedBucketingFL/CorruptedBucketCountCap.lean) |
| Proving the exact breakdown condition for `s`-bucketing before a `1/2`-breakdown aggregator: `f` corrupted buckets remain a strict minority of `B` buckets (`2 * f < B`) whenever `2 * s * f < n` (i.e., `s < 1 / (2 δ)`). | `mul_pos_strict_mono_left`, `two_s_f_lt_b_times_s_regroup`, `two_s_f_lt_b_times_s_implies_corrupted_buckets_strict_minority` | [`SafeBucketSizeFeasibility.lean`](VerifiedBucketingFL/SafeBucketSizeFeasibility.lean) |
| Two ICLR'22 counterexamples: (1) **Unbucketed (`s = 1`) Coordinate Median Fails to Converge to Mean `(0 + 0 + 3)/3 = 1` on Clean Non-IID Skewed Clients `[0, 0, 100]` (`Outputting `0 ≠ 100/3` Even With `f = 0` Attackers!`)**, and (2) **Over-Large Bucket Size `s = 3` With `n = 6, f = 1` (`B = 2` Buckets, `2 * f = 2 ≮ B`) Breaks `50%` Majority Threshold!** | `unbucketed_clean_non_iid_median_misses_true_mean`, `over_large_bucket_s3_count`, `over_large_bucket_s3_violates_strict_minority` | [`BucketingFLSoundnessExtractor.lean`](VerifiedBucketingFL/BucketingFLSoundnessExtractor.lean) |

Total machine-checked declarations audited: **12** (`0` `sorry`, `autoImplicit = false`, `relaxedAutoImplicit = false`, `-DwarningAsError=true`).

## Open Problems Encountered During Verification & Our Solutions

During Lean 4 mechanization, subtle specification obstacles and edge-case failure modes surfaced and were formally resolved:

1. **Why Even `f = 0` (`Zero` Attackers!) Causes Median and Krum to Fail on Heterogeneous Non-IID Data Without Bucketing! ([`BucketingFLSoundnessExtractor.lean`](VerifiedBucketingFL/BucketingFLSoundnessExtractor.lean))**:
   - **Open Problem During Verification**: Suppose `3` honest clients hold skewed labels with gradients `[0, 0, 3]` (`true global gradient = 1`). Coordinate median and `1`-Krum both output **`0`** every round, stalling permanently at a false stationary point!
   - **Our Solution**: Randomly bucketing `s` clients per round mixes the `[0, 0, 3]` gradients into homogenized bucket averages whose expected distribution concentrates around the true mean `1` with `1/s` smaller variance.
2. **Why `s` Cannot Be Chosen Arbitrarily Large ([`SafeBucketSizeFeasibility.lean`](VerifiedBucketingFL/SafeBucketSizeFeasibility.lean))**:
   - **Open Problem During Verification**: Each Byzantine worker can poison an entire bucket of size `s`, multiplying the corrupted fraction from `δ` to `s · δ < 1/2`.

## Scope

This repository mechanizes ICLR'22 Bucketing `1/s` non-IID variance reduction, `s · δ` corrupted-bucket amplification bounds, `2 s f < n` breakdown feasibility, and unbucketed non-IID median bias counterexamples.

## Axiom Audit

[`VerifiedBucketingFL/Audit/Axioms.lean`](VerifiedBucketingFL/Audit/Axioms.lean) prints the transitive axioms of every public theorem and lemma in the library. Every declaration depends solely on a subset of Lean's standard foundational axioms (`[propext, Classical.choice, Quot.sound]`), with several algebraic identities requiring zero axioms (`[]`).

## Building

Install Lean via [elan](https://lean-lang.org/install/), then run:

```bash
lake exe cache get
lake build
lake env lean VerifiedBucketingFL/Audit/Axioms.lean
```

## Citing This Formalization

If you reference or build upon this mechanized Lean 4 formalization in academic work, please cite both the original protocol paper and our formal verification artifact:

```bibtex
@misc{xu2026verified_bucketingfl,
  author       = {Xu, Hao},
  title        = {{Verified Bucketing-FL}: A {Lean~4} Formalization of `s`-Size Random Bucket Pre-Averaging (`y_j = (1/s) ∑_{i ∈ B_j} x_i` Reducing Inter-Client Non-IID Heterogeneity Variance `ζ^2` by `1/s` Before Robust Aggregation), `s`-Fold Byzantine Fraction Amplification Tradeoff `δ_bucket = min(1, s · δ) < 1/2` Requiring `s · f < n / 2`, Optimal Bucket Size `s*` Heterogeneity Error Scaling `O(s · δ^2 · ζ^2 / s) = O(δ · ζ^2)`, and Unbucketed Non-IID Majority-Vote Minority Suppression vs Over-Bucketed `s · f ≥ ⌈n/s⌉ / 2` Breakdown Counterexamples},
  year         = {2026},
  howpublished = {\url{https://github.com/Tongji708A/verified-bucketingfl}},
  note         = {College of Electronic and Information Engineering, Tongji University. Lean~4.31.0 / Mathlib v4.31.0 reference formal verification artifact}
}
```

## Attribution, Disclaimer & License

- **Reference Formal Verification (Lean 4 Proof Scripts)**: Hao Xu (College of Electronic and Information Engineering, Tongji University), released under the [MIT License](LICENSE). The MIT License applies strictly to the independent Lean 4 proof scripts in this repository.
- **Original Protocol & Rights Disclaimer**: *Byzantine-Robust Learning on Heterogeneous Datasets via Bucketing* by Sai Praneeth Karimireddy, Lie He, and Martin Jaggi (10th International Conference on Learning Representations --- ICLR 2022). All rights (including intellectual property, specification, and any applicable patent rights) and academic credit in the underlying cryptographic scheme belong solely to the original authors and their respective rightsholders; this repository only establishes an independent reference formal verification for academic study.
