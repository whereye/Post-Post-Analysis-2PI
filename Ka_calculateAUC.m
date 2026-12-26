%% 代码简介 by weiyi 2025/5/27
% 功能：计算特定区间内的ROI数据曲线下面积
% 输入：dataMatrix = data.DFF / data.oasis.denoisedF
% 输出：AUC

%% 输入参数 

% 模式 1 直接填写 [起始帧 终止帧]，留空则尝试模式 2。
% frameDuration = [1990 2020];  % 原示例
frameDuration = [];

% 模式 2 输入刺激帧与前后帧数。两个模式都没有设置时跳过。
% stimPoint = 506; preFrame = 10; postFrame = 25;  % 实测示例
stimPoint = [];
preFrame = [];
postFrame = [];
if isempty(frameDuration)
    if isempty(stimPoint) || isempty(preFrame) || isempty(postFrame)
        disp('跳过 Ka，请设置 frameDuration 或刺激帧及前后帧数。');
        return
    end
    validateattributes(stimPoint, {'numeric'}, {'scalar','integer','positive'});
    validateattributes(preFrame, {'numeric'}, {'scalar','integer','nonnegative'});
    validateattributes(postFrame, {'numeric'}, {'scalar','integer','nonnegative'});
    frameDuration = [stimPoint-preFrame stimPoint+postFrame];
end
dataMatrix = data.DFF;
validateattributes(frameDuration, {'numeric'}, {'row','numel',2,'integer','positive','<=',size(dataMatrix,2)});
if frameDuration(1) > frameDuration(2)
    error('AUC 起始帧不得超过终止帧。');
end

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