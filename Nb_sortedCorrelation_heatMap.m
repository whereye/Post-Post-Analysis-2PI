%% 代码简介 by weiyi 2025/5/27
% 功能：绘制相关性系数热力图
% 输入：
% 输出：

%% 输入参数
dataMatrix = data.correlationIndex;
figSize = [600 600];
colorRange = [0 1];
showColorbar = false;
xyRatio = 1;
mapType = 'jet'; % 常用colormap包括: 'jet', 'parula', 'hot', 'cool', 'turbo'
showAxisTicks = false;
showAxisLabels = true;
doSort = true;

%% 保存图片和执行代码

format = 'png';
resolution = 300;

n = length(data.analyzedProcess) + 1;
step = sprintf("step%d ", n);

% Example：
% ka_correlationMap(corrMatrix, [600, 600], [0 1], true, 1, 'turbo', false, true);
nb_sortedCorrelationMap(dataMatrix, figSize, colorRange, showColorbar, xyRatio, mapType, showAxisTicks, showAxisLabels,doSort)

figSize_note = ad_stringCombination(" - figSize ", figSize);
colorRange_note = ad_stringCombination(" - colorBar ", colorRange);
xyRatio_note = ad_stringCombination(" - xyRatio", xyRatio);
mapType_note = sprintf(" - maptype %s", mapType);

processNote = "CorHeatMap" + figSize_note + colorRange_note + xyRatio_note + mapType_note;

filename = step + processNote;

processDescription = "Nb_sortedCorrelation_heatMap";

ac_saveFigure(filename, format, resolution);

%% 在data.analyzedProcess中存储代码运行历史
% 将该处理步骤写入analyzedProcess中
data = aa_addProcess(data, processDescription, processNote);
% 保存处理后的data文件
data = Aa_saveData(data);
