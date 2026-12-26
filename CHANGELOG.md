# Changelog

[English guide](README.md) · [中文使用说明](README_CN.md)

## 1.1.0 — proposed

Based on the 2026-05-02 analysis scripts, with public defaults and documentation.

### New analyses

- Ra counts event peaks per ROI in each inclusive stimulus window. The output includes event counts, logical response flags, responsive ROI counts and percentages.
- Ma adds `data.correlationIndex_cell`, the mean Spearman coefficient for each ROI after excluding self-correlations and NaN values. Zeros and negative values remain in the mean.

### Changes affecting interpretation

- Pa accepts minimum and maximum consecutive above-threshold frames. The current defaults are 3 and 70 inclusive. Previously the minimum was one second for median/MAD, 0.3 seconds for mean/MAD and 0.2 seconds for the standard-deviation variant, rounded up to whole frames. There was no upper limit. Recheck event counts when comparing versions.
- The batch example now includes deconvolution, plotting, event extraction, evoked responses and windowed AUC. Ra and Kc skip their work until configured. The summary reads whole-trace `mean_AUC` from Kb, which is separate from Kc.
- The trace plot divisor changed from 200 to 100. This affects display scale.

### Data handling and distribution

- A shared `analysisFileName.m` selects the MAT file for saving and batch input. The summary output is independently named. Empty experiment-specific inputs now select documented defaults or skip the relevant step.
- Da computes the original binary indicators (denoised fluorescence > 0.1, inferred spike signal ≠ 0) and counts nonzero spike frames directly. This removes the dependency on a local helper that wrote a second file with a fixed name. OASIS is still installed separately.
- Frame filtering no longer treats ROI coordinates as time-series columns. Alternative event detector examples now pass both duration bounds.
- Moved entry scripts to the repository root and the historical spreadsheet to `docs/`. Added English and Chinese guides and exclusions for local data and dependencies.

## Initial public snapshot

[2026-02-08 source snapshot · 38d6e03](https://github.com/whereye/Post-Post-Analysis-2PI/tree/38d6e03c09c8ce775830a0aa61c3328ad411e57c)

Original public MATLAB and Python analysis files. This link identifies the exact baseline independently of release tags.
