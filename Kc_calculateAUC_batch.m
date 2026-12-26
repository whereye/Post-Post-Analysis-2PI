%% 代码简介 by weiyi 2025/5/27
% 功能：计算特定区间内的ROI数据曲线下面积(输入一个[]带有多个刺激时间点）
% 输入：dataMatrix = data.DFF / data.oasis.denoisedF
% 输出：AUC

%% 输入参数 

% 【模式3】输入多个刺激的时间点，根据时间点判断duration的起止点
% stimSum = [505 1001 1504 2007];  % 实测示例
stimSum = [];  % 刺激帧列表
% preFrame = 10;  % 实测示例
preFrame = [];  % 刺激前帧数
% postFrame = 25;  % 实测示例
postFrame = [];  % 刺激后帧数
if isempty(stimSum) || isempty(preFrame) || isempty(postFrame)
    disp('跳过 Kc，请先填写刺激帧列表及前后帧数。');
    return
end
validateattributes(stimSum, {'numeric'}, {'vector','integer','positive'});
validateattributes(preFrame, {'numeric'}, {'scalar','integer','nonnegative'});
validateattributes(postFrame, {'numeric'}, {'scalar','integer','nonnegative'});
dataMatrix = data.DFF;
if any(stimSum-preFrame < 1) || any(stimSum+postFrame > size(dataMatrix,2))
    error('AUC 时间窗超出数据范围，请检查刺激帧和前后帧数。');
end


stim_num = length(stimSum);
for i = 1:stim_num
    stimPoint = stimSum(i);
    startFrame = stimPoint-preFrame;
    endFrame = stimPoint+postFrame;
    frameDuration = [startFrame endFrame];

    %% 计算AUC的代码
    data = ka_calculateAUC(data, dataMatrix, frameDuration);
    data = kb_calculateAUC_zscore(data, dataMatrix, frameDuration);
end

%% 保存用代码
processDescription = "Kc_calculateAUC_batch";
processNote = ad_stringCombination("stimSum: ", stimSum(:).') + ...
    sprintf(" | preFrame: %d | postFrame: %d", preFrame, postFrame);

%% 在data.analyzedProcess中存储代码运行历史
% 将该处理步骤写入analyzedProcess中
data = aa_addProcess(data, processDescription, processNote);
% 保存处理后的data文件
data = Aa_saveData(data);