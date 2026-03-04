%% 代码简介 by weiyi 2025/5/27
% 功能：计算相关性系数
% 输入：dataMatrix = data.oasis.denoisedF / data.DFF
% 输出：相关性系数

%% 输入的参数
index = [];
dataMatrix = data.oasis.denoisedF;
% dataMatrix = data.DFF;
frameDuration = [];

%% 执行代码
frameDuration_note = ad_stringCombination ("duration: ", frameDuration);
index_note = ad_stringCombination(" - index: ",index);

processDescription = "Ma_calculateCorrelation";
processNote = frameDuration_note + index_note;

data = ma_calculateCorrlation(index, dataMatrix, frameDuration, data);
data = mb_corrlateWithDistance (data);
mc_correlationLineChart(data)

%% 在data.analyzedProcess中存储代码运行历史
% 将该处理步骤写入analyzedProcess中
data = aa_addProcess(data, processDescription, processNote);
% 保存处理后的data文件
data = Aa_saveData(data);