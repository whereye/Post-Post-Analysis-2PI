%% 代码简介 by weiyi 2025/5/27
% 功能：绘制ROI和相关性系数可视化线图，线的颜色与相关性系数呈正相关
% 输入：
% 输出：

%% 输入参数
showColorbar = false;
colorMapType = 'turbo';% 常用colormap包括: 'jet', 'parula', 'hot', 'cool', 'turbo'
colorLimits = [0, 1.0];
lineWidth = 1;

%% 执行代码及保存图片
oa_corrLineWithROI(data, showColorbar, colorMapType, colorLimits, lineWidth);

format = 'png';
resolution = 300;

n = length(data.analyzedProcess) +1;
step = sprintf("step%d", n);

colorLimits_note = ad_stringCombination(" - colorBar ", colorLimits);
lineWidth_note = ad_stringCombination(" - lineWidth ", lineWidth);

filename = step + "correlatio_ROImap" + colorLimits_note + lineWidth_note;
processNote = "correlatio_ROImap" + colorLimits_note + lineWidth_note;

ac_saveFigure(filename, format, resolution)


%% 在data.analyzedProcess中存储代码运行历史
% 将该处理步骤写入analyzedProcess中
data = aa_addProcess(data, processDescription, processNote);
% 保存处理后的data文件
data = Aa_saveData(data);