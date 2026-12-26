%% 代码简介 by weiyi 2025/5/27
% 功能：根据特定的规则，以特定区间段内的数据作为排序的标准，对所有数据进行自动重新排序
% 输入：data（排序前）
% 输出：data（排序后）

%% 输入参数设置
rawData = data.DFF;
% duration = [495 525];  % 实测示例
duration = [];  % 留空时按全程排序
if isempty(duration)
    duration = [1 size(rawData, 2)];
end
% threshold = 50;  % 实测示例
threshold = [];  % 模式 1、3 需填写阈值
% mode = 3;  % 实测示例
mode = [];  % 1 按阈值，2 按峰值，3 混合。留空沿用混合模式
if isempty(mode), mode = 3; end
validateattributes(mode, {'numeric'}, {'scalar','integer','>=',1,'<=',3});
if ismember(mode,[1 3]) && isempty(threshold)
    disp('跳过 Ja，当前排序模式需要填写 threshold。');
    return
end

%% 排序模式选择
if mode == 1
    index = jb_sortIndex_withThreshold(rawData, duration, threshold);
    modeType = "Threshold";
elseif mode == 2
    index = jc_sortIndex_withoutThreshold(rawData, duration);
    modeType = "Maximum";
elseif mode == 3
    index = jd_sortIndex_mix(rawData, duration, threshold);
    modeType = "Mix";
end

%% 排序代码及保存代码的运行
data = ja_rankData(data, index);

processDescription = "Ja_rankData_auto";
duration_note = ad_stringCombination ("duration: ", duration);
threshold_note = ad_stringCombination (" - threshold: ", threshold);
mode_note = sprintf(" - mode: %s", modeType);
processNote = duration_note + threshold_note + mode_note;

%% 在data.analyzedProcess中存储代码运行历史
% 将该处理步骤写入analyzedProcess中
data = aa_addProcess(data, processDescription, processNote);
% 保存处理后的data文件
data = Aa_saveData(data);