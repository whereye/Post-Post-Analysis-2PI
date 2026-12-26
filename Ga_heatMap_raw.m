%% 代码简介 by weiyi 2025/5/27
% 功能：绘制选定ROI和选定区间段内的热力图，无均一化，展示的为原始数据
% 输入：data.DFF或data.oasis.denoisedF
% 输出：热力图，并保存在当前文件夹内

%% Introduction by weiyi 2025/5/27
% function: output heatmap of selected ROI and duration, non-normalized
% Input: data.DFF or data.oasis.denoisedF
% Output: Heatmap,auto save in current folder

%% 参数说明 Parameters：
% - dataMatrix: n×N double，n个神经元，N为时间点
% - index: 要绘制的神经元索引，例如 [1 3 5]，为空[]时绘制全部
% - frameDuration: 时间区间，例如 [0 1000]，为空[]时绘制全部
% - whiteLine: 时间点上画白线标识，例如 [500 1000]，为空[]时不画线
% - figSize: 图像大小，例如 [600 400]
% - colorRange: 色标范围（如 [0 80]）
% - showXYTicks：是否展示xy刻度（true / false）
% - showColorbar：是否展示color bar（true / false）
% - mapType：热力图的类型（'Parula' 'Turbo' 'Jet'）
% - xyRatio：x轴和y轴的比例（例如[8 3]）

% 针对输入的数据类型
dataMatrix = data.DFF;  
% dataMatrix = data.oasis.denoisedF;
% frameDuration = [495 525];  % 实测示例
frameDuration = [];  % [] 绘制全部帧，也可填 [起始帧 终止帧]
index = []; 

% 针对显示效果
% colorRange = [0 50];  % 实测示例
colorRange = [];  % [] 自动选择色标范围
% figSize = [300 500];  % 实测示例
figSize = [];  % [] 使用绘图函数默认尺寸
% xyRatio = [3 5];  % 实测示例
xyRatio = [];  % [] 使用绘图函数默认比例
% figSize = [1000 500];
% xyRatio = [2 1];
% whiteLine = [505];  % 实测示例
whiteLine = [];  % [] 不画刺激标记线
mapType = 'jet'; % 常用colormap包括: 'jet', 'parula', 'hot', 'cool'
showXYTicks = true;
showColorbar = true;

%% 保存当前图像到指定格式的文件中
% filename: 保存的文件名（不带后缀，如 'Figure1'）
% format: 图片格式，如 'png', 'tif', 'tiff', 'jpg', 'jpeg', 'pdf', 'eps', 'svg'
% resolution: 分辨率（单位 dpi），如 300
format = 'png';
resolution = 300;

n = length(data.analyzedProcess) +1;
step = sprintf ("step%d ", n);

frameDuration_note = ad_stringCombination ("duration ", frameDuration);
index_note = ad_stringCombination(" - index: ",index);
whiteLine_note = ad_stringCombination (" - WL ", whiteLine);
figSize_note = ad_stringCombination (" - figSize", figSize);
colorRange_note = ad_stringCombination (" - colorBar ", colorRange);

filename = step + " heatmap " +frameDuration_note + whiteLine_note + colorRange_note;

processDescription = "Ga_heatMap_raw";
processNote = frameDuration_note + index_note + whiteLine_note + figSize_note + colorRange_note;

ga_heatMap(dataMatrix, index, frameDuration, whiteLine, figSize, data, colorRange, ...
                    showXYTicks, showColorbar, mapType, xyRatio)
ac_saveFigure(filename, format, resolution)

%% 在data.analyzedProcess中存储代码运行历史
% 将该处理步骤写入analyzedProcess中
data = aa_addProcess(data, processDescription, processNote);
% 保存处理后的data文件
data = Aa_saveData(data);