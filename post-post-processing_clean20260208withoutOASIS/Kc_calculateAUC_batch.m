%% 代码简介 by weiyi 2025/5/27
% 功能：计算特定区间内的ROI数据曲线下面积(输入一个[]带有多个刺激时间点）
% 输入：dataMatrix = data.DFF / data.oasis.denoisedF
% 输出：AUC

%% 输入参数 
dataMatrix = data.DFF;

% 【模式3】输入多个刺激的时间点，根据时间点判断duration的起止点
stimSum = [501 917 1507 2004];
preFrame = 10;
postFrame = 25;


stim_num = length(stimSum);
for i = 1:stim_num
    stimPoint = stimSum(i);
    startFrame = stimPoint-preFrame;
    endFrame = stimPoint+postFrame;
    frameDuration(1) = startFrame;
    frameDuration(2) = endFrame;

    %% 计算AUC的代码
    data = ka_calculateAUC(data, dataMatrix, frameDuration);
    data = kb_calculateAUC_zscore(data, dataMatrix, frameDuration);
end

%% 保存用代码
processDescription = "Kc_calculateAUC_batch";
frameDuration_note = ad_stringCombination ("duration: ",frameDuration);
processNote = frameDuration_note;

%% 在data.analyzedProcess中存储代码运行历史
% 将该处理步骤写入analyzedProcess中
data = aa_addProcess(data, processDescription, processNote);
% 保存处理后的data文件
data = Aa_saveData(data);