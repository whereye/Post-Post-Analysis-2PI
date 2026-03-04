%% 代码简介 by weiyi 2025/5/27
% 功能：计算特定区间内的ROI数据曲线下面积
% 输入：dataMatrix = data.DFF / data.oasis.denoisedF
% 输出：AUC

%% 输入参数 
dataMatrix = data.DFF;
frameDuration(1) = 1;
frameDuration(2) = length(dataMatrix);

%% 计算AUC的代码
data = kc_calculateAUC_whole(data, dataMatrix, frameDuration);
data = kd_calculateAUC_zscore_whole(data, dataMatrix, frameDuration);

%% 保存用代码
processDescription = "Kb_calculateAUC_wholeTrace";
frameDuration_note = ad_stringCombination ("duration: ",frameDuration);
processNote = frameDuration_note;

%% 在data.analyzedProcess中存储代码运行历史
% 将该处理步骤写入analyzedProcess中
data = aa_addProcess(data, processDescription, processNote);
% 保存处理后的data文件
data = Aa_saveData(data);