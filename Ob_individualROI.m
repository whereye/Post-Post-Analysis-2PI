%% 代码简介 by weiyi 2025/5/27
% 功能：绘制ROI和相关性系数可视化线图，线的颜色与相关性系数呈正相关
% 输入：
% 输出：

%% 输入参数
showColorbar = true;
colorMapType = 'turbo';% 常用colormap包括: 'jet', 'parula', 'hot', 'cool', 'turbo'
% colorLimits = [0, 0.5];  % 实测示例
colorLimits = [];  % [] 采用绘图函数默认值 [0 1]
lineWidth = 1;

format = 'png';
resolution = 300;
% ROI_matrix = [8 16 21 36];  % 实测示例
ROI_matrix = [];  % 需要单独绘制的 ROI 编号，留空则跳过
if isempty(ROI_matrix)
    disp('跳过 Ob，请先填写需要单独绘制的 ROI 编号。');
    return
end
validateattributes(ROI_matrix, {'numeric'}, {'row','integer','positive','<=',size(data.correlationIndex,1)});
for i = 1:length(ROI_matrix)
    ROI_index = ROI_matrix(i);
    ob_individualROI(data, showColorbar, colorMapType, colorLimits, lineWidth, ROI_index);
    ROI = sprintf("ROI%d",ROI_index);
    colorLimits_note = ad_stringCombination(" - colorBar ", colorLimits);
    lineWidth_note = ad_stringCombination(" - lineWidth ", lineWidth);
    % filename = ROI + " P15";  % 实测示例
    filename = ROI;

    ac_saveFigure(filename, format, resolution)
end


n = length(data.analyzedProcess) +1;
% step = sprintf("step%d", n);
% processNote = "correlatio_ROImap" + colorLimits_note + lineWidth_note;




%% 在data.analyzedProcess中存储代码运行历史
% 将该处理步骤写入analyzedProcess中
% data = aa_addProcess(data, processDescription, processNote);
% 保存处理后的data文件
% data = Aa_saveData(data);