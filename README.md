# Post-Post Analysis for Two-Photon Calcium Imaging

**English** · [简体中文](README_CN.md) · [Changes](CHANGELOG.md)

Analyze preprocessed two-photon calcium recordings in MATLAB. Start with one ΔF/F trace per region of interest (ROI). Detect GCaMP events, measure responses around stimuli, integrate signals, or relate activity correlations to ROI locations.

**First run** · Try the small [event-window example](#check-a-response-window) without imaging files. For your own recording, see [Analyze one field](#analyze-one-field). The upstream motion correction and ROI segmentation pipeline is separate.

## Set up MATLAB

Open the repository root as the MATLAB current folder. Run these lines in the Command Window before changing to an output folder.

```matlab
projectRoot = pwd;
addpath(projectRoot, fullfile(projectRoot, 'tool'));
which analysisFileName -all
which ra_evokedNeuronExtract -all
```

If you see several copies, keep only the intended version on your path. Use the exact capitalization shown in each filename. No minimum MATLAB release has been verified. The scripts use string arrays, `readcell`, `tiledlayout` and `exportgraphics`.

| Task | Dependencies |
| --- | --- |
| Default event detector and correlations | Statistics and Machine Learning Toolbox functions such as `mad`, `corr` and `nanmean` |
| Deconvolution and the default batch sequence | Install [OASIS MATLAB](https://github.com/zhoupc/OASIS_matlab) separately following its setup instructions. Check `which deconvolveCa -all`. |
| Pixel-level imaging and overlays | Image Processing Toolbox for functions such as `imfilter` and `gray2ind` |
| Optional utilities | [Peak analysis](tool/p_analyzedCaTraces.m) uses `findpeaks` from Signal Processing Toolbox. [Name_Capture.py](python/Name_Capture.py) uses Python and `openpyxl` to list filenames. |

## Check a response window

This example calls the two counting functions directly. It uses peak frame numbers, needs no OASIS installation and writes no files.

```matlab
toy = struct();
toy.GCaMPevent.eventFrame = {[98 102 207], [97 201], []};
toy = ra_evokedNeuronExtract(toy, [100 200], 2, 5);
toy = rb_evokedRaio(toy);
assert(isequal(toy.evokedNeuron.eventCount, [2 0; 0 1; 0 0]));
assert(isequal(toy.evokedNeuron.responsiveNeuronCount, [1 1]));
disp(toy.evokedNeuron.responsiveNeuronRatio)
```

Both windows contain peaks from one of three ROIs, so expect about **33.33%** twice. Two peaks from the same ROI count as one responsive ROI. The example tests window membership only. A peak in a window does not establish that a stimulus caused it.

## Analyze one field

1. Open [analysisFileName.m](analysisFileName.m) and edit `baseName`, for example `'Field01_run2'`. The default is `'AnalyzedData'`. Each save replaces the same MAT file in MATLAB's current folder. Use a separate output folder for each recording and keep the original input elsewhere.
2. Load a MAT file containing a scalar struct named `data`. For a minimal event workflow, replace the example path below with your input file. Run the commands from a writable, empty output folder.
3. Inspect the plots, `data.GCaMPevent` and the saved file. To run the full example instead, reload the input and follow the next section.

```matlab
load('input.mat', 'data')
assert(isscalar(data) && isstruct(data))
assert(data.numFrames == size(data.DFF, 2) && data.frameRate > 0)
Ba_copyData
Pa_extractGCaMPevents
disp(data.GCaMPevent.eventFrame{1})
disp(analysisFileName())
```

| Input field | Shape and use |
| --- | --- |
| `data.DFF` | Numeric matrix, N ROIs × T frames. Preserve the input scale when setting thresholds. |
| `data.frameRate`, `data.numFrames` | Positive frames per second and number of frames T. Frame indices start at 1. |
| `data.cellMasks` | 1 × N cell array. Each cell holds an M × 2 matrix of outline coordinates in x, y order. Required by Ca and Ia. |
| `data.avg_projection`, `data.activity_map` | Projection image for Ia and Ib. Ib also needs the activity image. |
| `data.filename`, `data.xPixels`, `data.yPixels` | Multipage TIFF path and image dimensions for the separate Qa/Qb workflow. |

## Choose a workflow

[AAA_BatchAnalysis](AAA_BatchAnalysis.m) runs the active sequence on **one loaded recording**. Its current order is Ba → Ca → Da → Ga → Ha → Pa (calls Hb) → Ia → Ra → Kc. Edit parameters inside the respective scripts. An example line starting with `%` is inactive. Put your values on the active line so a later `[]` assignment does not reset them.

```mermaid
flowchart TD
    B["Ba · Initialize data"] --> P["Pa · Detect peaks"]
    P --> R["Ra · Count responsive ROIs"]
    B --> K["Ka / Kb / Kc · Integrate traces"]
    B --> C["Ca · ROI centers"]
    C --> L["La · Pairwise distances"]
    B --> D["Da · Deconvolve"]
    L --> M["Ma · Spearman correlations"]
    D --> M
    M --> N["N / O · Plot correlations"]
```

The diagram shows dependencies for selected paths. Pa and the K scripts use `data.DFF` by default. Ma uses `data.oasis.denoisedF` and needs distances from La. Rerun derived analyses after changing ROI order or trimming frames. Check `numFrames` and remap stimulus indices after trimming. The filter helpers copy selected fields and do not update all metadata.

### Event detection and response

- [Pa](Pa_extractGCaMPevents.m) defaults to [median/MAD detection](tool/pa_extractGCaMPevents_MAD_MAD.m). A trace must strictly exceed its median plus `c × MAD / 0.6745`. The defaults are `c = 2` and **3–70 consecutive frames** inclusive. Convert these limits using your acquisition rate. `eventFrame` records the first maximum of each retained segment.
- [Ra](Ra_EvokedNeuronAnalysis.m) needs `stim_point`, `before_frame` and `after_frame`. The inclusive window runs from `max(1, stimulus - before_frame)` through `stimulus + after_frame`. For stimulus 505 and end offset 25, setting `before_frame` to 2 gives 503–530. Setting it to −2 gives 507–530. Check the recording end and overlapping windows before interpreting results.
- `data.evokedNeuron.eventCount` and `hasEvent` are N × stimuli. `responsiveNeuronRatio` is the percentage of **all** ROIs with one or more peaks in each window. In contrast, [pb_analyzeEvent](tool/pb_analyzeEvent.m) leaves event-free ROI frequencies as NaN and omits them from `event_all_freq`.

### Script index

| Scripts | Purpose and outputs |
| --- | --- |
| [Aa](Aa_saveData.m) · [Ba](Ba_copyData.m) | Save `data` and start a processing history in `data.analyzedProcess`. |
| [Ca](Ca_maskCoordinates.m) · [Da](Da_denoised_and_deconvolve.m) | Mean outline coordinates and OASIS outputs. `spike_count` counts nonzero inferred spike frames per ROI. |
| [Ea](Ea_filterData_delete.m) · [Eb](Eb_filterData_keep.m) · [Ec](Ec_filterData_range.m) · [Ed](Ed_filterData_autoByEvent.m) | Delete, keep, select a range or exclude low-event ROIs. Run Pa before Ed. Use ascending unique indices for Eb. E, F and J helpers expect `data.oasis`. |
| [Fa](Fa_filterData_frameDuration.m) · [Fb](Fb_filterData_frameDeletion.m) | Keep a frame interval or delete paired inclusive intervals. Empty filter inputs skip processing. |
| [Ga](Ga_heatMap_raw.m) · [Gb](Gb_heatMap_normalized.m) · [Ha](Ha_plotDFF_traces.m) · [Hb](Hb_plotEVent.m) · [He](He_plotDFF_traces_afterEd.m) | Raw and normalized heatmaps, traces, events and highlighted exclusions. Empty plot ranges show the full trace. |
| [Ia](Ia_aveProj_withROI.m) · [Ib](Ib_actMap_aveMap.m) | ROI outlines on a projection or an activity overlay. |
| [Ja](Ja_rankData_auto.m) · [Jb](Jb_rankData_manual.m) | Sort by threshold, maximum or mixed rules, or prioritize selected ROIs manually. |
| [Ka](Ka_calculateAUC.m) · [Kb](Kb_calculateAUC_wholeTrace.m) · [Kc](Kc_calculateAUC_batch.m) | Integrate one window, the full trace or multiple windows. Kc requires `stimSum`, `preFrame` and `postFrame`. Ra and Kc skip independently if parameters are missing. |
| [La](La_calculateDistance.m) · [Ma](Ma_calculateCorrelation.m) | Euclidean distances in coordinate units and Spearman correlations. `correlationIndex_cell` excludes self and NaN, retaining zero and negative coefficients. |
| [Na](Na_correlation_heatMap.m) · [Nb](Nb_sortedCorrelation_heatMap.m) · [Oa](Oa_correlation_ROImap.m) · [Ob](Ob_individualROI.m) · [Oc](Oc_figureCombination.m) | Original and sorted matrices, spatial maps, individual ROIs and montages. Adjust color limits to display negative correlations. |
| [Qa](Qa_frameIntenExtrac.m) · [Qb](Qb_dFFcalculation.m) · [Smooth](Qc_smoothDFF.m) · [Plot](Qc_wholeFrameHeatMap.m) | Read TIFF frames into memory. Specify `F0_duration` and `dF_duration` as frame lists. Qb saves pixel-wise `data.dFF` in percent under a separate interval-based filename. |

### Summarize recordings

[AAA_BatchEvent](AAA_BatchEvent.m) reads **one folder path per Excel cell**, preferably a single column of absolute paths without a header. Leave `xlname` empty to choose a workbook. Each folder must contain the same `analysisFileName()`. The optional Python file list needs editing before use as a folder list.

The default summary `dataSum.mat` contains amplitude, duration, frequency and `mean_AUC`. Run **Kb** for the last field. It averages the ROI integrals and divides by recording duration, assuming T ≥ N. Kc instead writes window fields such as `data.AUC.mean_AUC_495_530`. Missing inputs or fields generate warnings and leave NaN entries. With no successfully loaded recording, the script skips saving. Change `savedName` to preserve previous summaries.

## Provenance and citation

Developed by **Weiyi Ye**. When reporting an analysis, cite [this repository](https://github.com/whereye/Post-Post-Analysis-2PI) with the exact commit, frame rate, event settings and window definitions. Credit the [OASIS authors](https://github.com/zhoupc/OASIS_matlab) when using deconvolution. The included [progress utilities](tool/progress.m) credit J.-A. Adrian. The [original module spreadsheet](docs/代码汇总20250527.xlsx) predates the current scripts.
