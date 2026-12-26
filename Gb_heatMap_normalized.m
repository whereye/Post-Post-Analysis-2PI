%% 代码简介 by weiyi 2025/5/27
% 功能：绘制选定ROI和选定区间段内的热力图，进行均一化，展示的为均一化后的原始数据
% 输入：data.DFF或data.oasis.denoisedF
% 输出：热力图，并保存在当前文件夹内

%% 参数说明：
% - dataMatrix: n×N double，n个神经元，N为时间点
% - index: 要绘制的神经元索引，例如 [1 3 5]，为空[]时绘制全部
% - frameDuration: 时间区间，例如 [0 1000]，为空[]时绘制全部
% - whiteLine: 时间点上画白线标识，例如 [500 1000]，为空[]时不画线，一般针对特殊刺激
% - figSize: 图像大小，例如 [600 400]
% - colorRange: 色标范围（如 [0 80]）
% - showXYTicks：是否展示xy刻度（true / false）
% - showColorbar：是否展示color bar（true / false）
% - mapType：热力图的类型（'Parula' 'Turbo' 'Jet'）
% - xyRatio：x轴和y轴的比例（例如[8 3]）

% 针对输入的数据类型
dataMatrix = data.DFF;  
% dataMatrix = data.oasis.denoisedF;
frameDuration = [];
index = [ ];   

% 针对显示效果
% colorRange = [0 1];  % 实测示例
colorRange = [];  % [] 使用绘图函数默认色标

% figSize = [1500 1000];  % 实测示例
figSize = [];  % [] 使用绘图函数默认尺寸
% xyRatio = [15 10];  % 实测示例
xyRatio = [];  % [] 使用绘图函数默认比例

whiteLine = [];
mapType = '';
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

filename = step + " norHeatMap " +frameDuration_note + whiteLine_note + colorRange_note;

processDescription = "Db_heatMap_normalized";
processNote = frameDuration_note + index_note + whiteLine_note + figSize_note + colorRange_note;

gb_heatMap_normalized(dataMatrix, index, frameDuration, whiteLine, figSize, ...
                               data, colorRange, showXYTicks, showColorbar, mapType, xyRatio)
ac_saveFigure(filename, format, resolution)

%% 在data.analyzedProcess中存储代码运行历史
% 将该处理步骤写入analyzedProcess中
data = aa_addProcess(data, processDescription, processNote);
% 保存处理后的data文件
data = Aa_saveData(data);