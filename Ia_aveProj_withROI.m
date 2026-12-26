%% 代码简介 by weiyi 2025/5/27
% 功能：绘制该成像的平均亮度投影，并展示圈选的ROI
% 输入：data.avg_projection & data.cellMasks
% 输出：平均亮度投影图和ROI

%% 输入的参数
% - roiColor：用于圈选ROI的线的颜色
% - roiLineWidth：用于圈选ROI的线的粗细
% - figSize：图的大小，例如[600 400]
% - colorRange：色标范围，如[0 1]
% - showXYTicks：是否展示xy刻度（true / false）
% - showColorbar：是否展示color bar（true / false）
% - xyRatio：x轴和y轴的比例（例如[8 3]）

roiColor = 'w';
roiLineWidth = 1;
% figSize = [600 600];  % 实测示例
figSize = [];  % [] 使用绘图函数默认尺寸
% colorRange = [0 0.5];  % 实测示例
colorRange = [];  % [] 使用绘图函数默认色标
showXYTicks = false;
showColorbar = false;
% xyRatio = [1 1];  % 实测示例
xyRatio = [];  % [] 使用绘图函数默认比例

%% 运行作图代码
ia_aveProj_withROI(data, roiColor, roiLineWidth, figSize, colorRange, ...
                             showXYTicks, showColorbar, xyRatio)

%% 保存当前图像
format = 'png'; % 'png' 'tif' 'tiff' 'jpg' 'jpeg' 'pdf' 'eps' 'svg'
resolution = 300;

n = length(data.analyzedProcess) +1;
step = sprintf("step%d", n);

colorRange_note = ad_stringCombination(" - colorBar", colorRange);
figSize_note = ad_stringCombination(" - figSize", figSize);
roiLineWidth_note = ad_stringCombination(" - lineWidth", roiLineWidth);

filename = step + " aveProj " + colorRange_note + figSize_note + roiLineWidth_note;

processDescription = "Ia_average projection with ROIs";
processNote = colorRange_note + figSize_note + roiLineWidth_note;

ac_saveFigure(filename, format, resolution)

%% 在data.analyzedProcess中存储代码运行历史
% 将该处理步骤写入analyzedProcess中
data = aa_addProcess(data, processDescription, processNote);
% 保存处理后的data文件
data = Aa_saveData(data);