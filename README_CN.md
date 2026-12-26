# 双光子钙成像数据分析工具

[English](README.md) · **简体中文** · [版本记录](CHANGELOG.md)

这套 MATLAB 脚本用于分析已经完成预处理的双光子钙成像数据。每个感兴趣区域（ROI）对应一条 ΔF/F 曲线。你可以提取 GCaMP 事件、统计刺激窗口内的响应比例、计算曲线下面积（AUC），或分析神经元间的活动相关性与空间距离。

如果你只有原始 TIFF，请先在上游流程完成运动校正、ROI 圈选和信号提取。想先了解刺激响应的计算方式，可以直接运行下方的三神经元示例。

## 1. 设置路径和依赖

把 MATLAB 的当前文件夹切换到包含本文件的项目根目录。在命令窗口运行以下代码，然后再进入结果保存目录。

```matlab
projectRoot = pwd;
addpath(projectRoot, fullfile(projectRoot, 'tool'));
which analysisFileName -all
which ra_evokedNeuronExtract -all
```

若同一个函数出现多条路径，请确认 MATLAB 使用的是本次下载的版本。脚本和辅助函数的文件名有时只差首字母大小写，请按原名调用。最低兼容版本尚未验证，代码使用了字符串数组、`readcell`、`tiledlayout` 和 `exportgraphics` 等功能。

| 要运行的功能 | 需要准备的环境 |
| --- | --- |
| 默认事件提取、相关性分析 | Statistics and Machine Learning Toolbox，涉及 `mad`、`corr` 和 `nanmean` 等函数 |
| 去卷积和默认批量流程 | 按 [OASIS MATLAB](https://github.com/zhoupc/OASIS_matlab) 的说明单独安装。运行 `which deconvolveCa -all` 确认路径。 |
| 像素级平滑、图像叠加 | Image Processing Toolbox，涉及 `imfilter` 和 `gray2ind` 等函数 |
| 可选工具 | [峰值分析函数](tool/p_analyzedCaTraces.m) 使用 Signal Processing Toolbox 的 `findpeaks`。[文件名导出脚本](python/Name_Capture.py) 需要 Python 和 `openpyxl`。 |

## 2. 用三个 ROI 理解响应比例

这个示例直接给出峰值所在帧，无须实验数据和 OASIS，也不会写入文件。

```matlab
toy = struct();
toy.GCaMPevent.eventFrame = {[98 102 207], [97 201], []};
toy = ra_evokedNeuronExtract(toy, [100 200], 2, 5);
toy = rb_evokedRaio(toy);
assert(isequal(toy.evokedNeuron.eventCount, [2 0; 0 1; 0 0]));
assert(isequal(toy.evokedNeuron.responsiveNeuronCount, [1 1]));
disp(toy.evokedNeuron.responsiveNeuronRatio)
```

| 刺激帧 | 纳入的帧（含两端） | 窗口内的峰值 | 响应 ROI 占比 |
| --- | --- | --- | --- |
| 100 | 98–105 | ROI 1 在第 98、102 帧各有一个峰 | 1/3 ≈ 33.33% |
| 200 | 198–205 | ROI 2 在第 201 帧有一个峰 | 1/3 ≈ 33.33% |

同一个 ROI 在同一窗口出现两个峰，事件数记为 2，响应 ROI 数只记为 1。第 3 个 ROI 全程没有事件，仍计入分母。这个指标描述峰值是否落在指定窗口内，单凭它不能断定刺激引起了该事件。

## 3. 分析自己的第一个视野

1. 打开 [analysisFileName.m](analysisFileName.m)，设置 `baseName`，例如 `'Field01_run2'`。默认名称是 `'AnalyzedData'`，程序自动补充 `.mat`。**每次保存都会更新当前目录里的同名文件**。请保留原始输入，每个视野使用单独的输出文件夹。
2. 在 MATLAB 中进入一个可写的空结果目录。将下方 `input.mat` 换成自己的输入文件完整路径，确保文件内有一个名为 `data` 的标量结构体。
3. 依次运行下面的命令。Ba 初始化处理记录并保存，Pa 提取事件、调用 Hb 绘图。检查第一个 ROI 的事件峰值帧和保存文件名。

```matlab
load('input.mat', 'data')
assert(isscalar(data) && isstruct(data))
assert(data.numFrames == size(data.DFF, 2) && data.frameRate > 0)
Ba_copyData
Pa_extractGCaMPevents
disp(data.GCaMPevent.eventFrame{1})
disp(analysisFileName())
```

### 输入字段

| 字段 | 格式及用途 |
| --- | --- |
| `data.DFF` | N × T 数值矩阵，每行一个 ROI，每列一帧。设置阈值时请确认输入是比例还是百分数。 |
| `data.frameRate`、`data.numFrames` | 每秒采样帧数和总帧数 T。帧编号从 1 开始。 |
| `data.cellMasks` | 1 × N 元胞数组，每个元素是 M × 2 的 ROI 轮廓坐标，列顺序为 x、y。Ca 和 Ia 需要该字段。 |
| `data.avg_projection`、`data.activity_map` | Ia 和 Ib 使用平均投影图，Ib 还需要活动图。 |
| `data.filename`、`data.xPixels`、`data.yPixels` | Qa/Qb 整帧分析需要多页 TIFF 路径和图像尺寸。 |

## 4. 选择分析步骤

[AAA_BatchAnalysis](AAA_BatchAnalysis.m) 对**当前加载的一个视野**依次运行 Ba → Ca → Da → Ga → Ha → Pa（自动调用 Hb）→ Ia → Ra → Kc。若刚运行过上面的例子，建议重新加载原始输入并更改保存名，再尝试完整流程。

请进入各脚本修改参数。以 `%` 开头的实测示例仅供参考。要使用示例数值，请把数值复制到下方生效的赋值行。只去掉示例行的 `%` 时，后面的 `[]` 仍会覆盖前面的值。

下图展示几条常用分析路径的依赖关系。

```mermaid
flowchart TD
    B["Ba 初始化记录"] --> P["Pa 提取事件峰值"]
    P --> R["Ra 统计刺激窗口响应"]
    B --> K["Ka / Kb / Kc 计算 AUC"]
    B --> C["Ca 计算 ROI 中心"]
    C --> L["La 计算两两距离"]
    B --> D["Da 去卷积"]
    L --> M["Ma 计算 Spearman 相关性"]
    D --> M
    M --> N["N / O 相关性可视化"]
```

Pa 和 K 系列默认使用 `data.DFF`。Ma 默认使用 `data.oasis.denoisedF`，还会读取 La 算出的距离矩阵。若筛选或重排了 ROI，需重新生成依赖原顺序的结果。裁剪帧后请核对 `numFrames` 并重新确定刺激帧，筛选函数仅处理指定字段，部分元数据不会随之更新。

### 如何设置事件和刺激窗口

- [Pa](Pa_extractGCaMPevents.m) 默认使用[中位数和 MAD](tool/pa_extractGCaMPevents_MAD_MAD.m)。每个 ROI 的阈值为中位数加上 `c × MAD / 0.6745`。默认 `c = 2`，连续严格超过阈值 **3–70 帧**（含两端）才纳入。相同帧数在不同采样率下对应的秒数不同。每段首次达到最大值的帧记入 `eventFrame`。
- [Ra](Ra_EvokedNeuronAnalysis.m) 使用 `stim_point`、`before_frame` 和 `after_frame`。起点为 `max(1, 刺激帧 - before_frame)`，终点为 `刺激帧 + after_frame`。以第 505 帧刺激、终点偏移 25 帧为例，`before_frame = 2` 对应 503–530 帧，`before_frame = -2` 对应 507–530 帧。请检查是否有窗口重叠或超过记录末尾。
- `data.evokedNeuron.eventCount` 和 `hasEvent` 的每一行代表一个 ROI，每一列代表一次刺激。`responsiveNeuronRatio` 的分母为全部 ROI。[事件频率统计](tool/pb_analyzeEvent.m) 则将无事件 ROI 的频率保留为 NaN，计算 `event_all_freq` 时会忽略这些 ROI。

### 脚本索引

| 脚本 | 功能和主要输出 |
| --- | --- |
| [Aa](Aa_saveData.m) · [Ba](Ba_copyData.m) | 保存 `data`，在 `data.analyzedProcess` 中记录处理步骤。 |
| [Ca](Ca_maskCoordinates.m) · [Da](Da_denoised_and_deconvolve.m) | 计算轮廓点平均坐标，执行 OASIS 去卷积。`spike_count` 统计每个 ROI 推断信号非零的帧数。 |
| [Ea](Ea_filterData_delete.m) · [Eb](Eb_filterData_keep.m) · [Ec](Ec_filterData_range.m) · [Ed](Ed_filterData_autoByEvent.m) | 按编号删除、保留、选取范围或按事件数量排除 ROI。Eb 请使用升序且不重复的编号，Ed 前先运行 Pa。E、F、J 的辅助函数会访问 `data.oasis`。 |
| [Fa](Fa_filterData_frameDuration.m) · [Fb](Fb_filterData_frameDeletion.m) | 保留连续区间，或按成对起止帧删除区间。筛选条件留空时跳过。 |
| [Ga](Ga_heatMap_raw.m) · [Gb](Gb_heatMap_normalized.m) · [Ha](Ha_plotDFF_traces.m) · [Hb](Hb_plotEVent.m) · [He](He_plotDFF_traces_afterEd.m) | 原始或归一化热图、曲线、事件及待删除 ROI 标记。绘图时间范围留空时显示全程。 |
| [Ia](Ia_aveProj_withROI.m) · [Ib](Ib_actMap_aveMap.m) | 显示带轮廓的平均投影图，或叠加活动图。 |
| [Ja](Ja_rankData_auto.m) · [Jb](Jb_rankData_manual.m) | 按阈值、峰值或混合规则自动排序，也可手动将选定 ROI 排在前面。 |
| [Ka](Ka_calculateAUC.m) · [Kb](Kb_calculateAUC_wholeTrace.m) · [Kc](Kc_calculateAUC_batch.m) | 计算单窗口、全程或多窗口 AUC。Kc 需要 `stimSum`、`preFrame` 和 `postFrame`。Ra 和 Kc 各自判断参数，未设齐的步骤会跳过。 |
| [La](La_calculateDistance.m) · [Ma](Ma_calculateCorrelation.m) | 计算与坐标同单位的欧氏距离以及 Spearman 相关系数。`correlationIndex_cell` 排除自身和 NaN，保留零和负相关。 |
| [Na](Na_correlation_heatMap.m) · [Nb](Nb_sortedCorrelation_heatMap.m) · [Oa](Oa_correlation_ROImap.m) · [Ob](Ob_individualROI.m) · [Oc](Oc_figureCombination.m) | 显示原始矩阵、排序矩阵、空间连线、单 ROI 图和拼图。若要区分负相关，请调整色标下限。 |
| [Qa](Qa_frameIntenExtrac.m) · [Qb](Qb_dFFcalculation.m) · [平滑](Qc_smoothDFF.m) · [绘图](Qc_wholeFrameHeatMap.m) | Qa 将 TIFF 帧读入内存。Qb 接收基线与响应帧列表 `F0_duration`、`dF_duration`，计算像素级 `data.dFF`（百分数），按帧区间单独命名保存。 |

## 5. 汇总多个视野

[AAA_BatchEvent](AAA_BatchEvent.m) 读取 Excel 清单。建议只用一列，每个单元格填写一个数据文件夹的完整路径，不加表头。`xlname` 留空时可以弹窗选表。每个文件夹都应包含 `analysisFileName()` 指定的同名版本。Python 工具生成的是文件名清单，需先整理成文件夹路径。

默认输出 `dataSum.mat`，包含事件振幅、持续时间、频率和 `mean_AUC`。最后一项来自 **Kb 全程分析**，先对各 ROI 的积分取平均，再除以记录时长，代码假定帧数不少于 ROI 数量。Kc 的分窗结果单独保存在 `data.AUC` 中，例如 `data.AUC.mean_AUC_495_530`。

缺少指定文件或字段时，脚本会警告，对应数值保留 NaN。一个视野都没读到时，不会覆盖已有汇总文件。要保留多个汇总版本，请另行修改 `savedName`。

## 作者与引用

作者为 **Weiyi Ye（叶苇一）**。发表分析结果时，建议记录[仓库地址](https://github.com/whereye/Post-Post-Analysis-2PI)、实际使用的提交编号、采样率、事件判定参数和时间窗。使用去卷积时请同时引用 [OASIS 原作者的工作](https://github.com/zhoupc/OASIS_matlab)。[进度条工具](tool/progress.m) 署名为 J.-A. Adrian。[原始代码汇总表](docs/代码汇总20250527.xlsx) 早于当前脚本版本。
