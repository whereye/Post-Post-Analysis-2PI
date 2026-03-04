%% 代码简介 by weiyi 2025/5/27
% 功能：计算特定区间内的ROI数据曲线下面积
% 输入：dataMatrix = data.DFF / data.oasis.denoisedF
% 输出：AUC

%% 输入参数 
dataMatrix = data.DFF;

% % 【模式1】直接输入感兴趣的frame duration
% frameDuration = [1990 2020];

% 【模式2】输入刺激的时间点，根据时间点判断duration的起止点
stimPoint = 506;
startFrame = stimPoint-10;
endFrame = stimPoint+25;
frameDuration(1) = startFrame;
frameDuration(2) = endFrame;

%% 计算AUC的代码
data = ka_calculateAUC(data, dataMatrix, frameDuration);
data = kb_calculateAUC_zscore(data, dataMatrix, frameDuration);

%% 保存用代码
processDescription = "Ka_calculateAUC";
frameDuration_note = ad_stringCombination ("duration: ",frameDuration);
processNote = frameDuration_note;

%% 在data.analyzedProcess中存储代码运行历史
% 将该处理步骤写入analyzedProcess中
data = aa_addProcess(data, processDescription, processNote);
% 保存处理后的data文件
data = Aa_saveData(data);