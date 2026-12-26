%% 代码简介 by weiyi 2026/2/4
% 功能：删除输入的帧率范围内的数据
% 输入：索引集[a b c d ...]，单数列为删除的起始，偶数列为删除的终止
% 输出：data（仅保留上述帧数范围内的相关数据后）

%% 输入要删除的帧区间 [起点1 终点1 起点2 终点2 ...]
% index = [93 143 305 361 833 902 1547 1617];  % 实测示例
index = [];  % 成对的起止帧，留空则不删帧
if isempty(index)
    disp('跳过 Fb，请先填写要删除的帧范围。');
    return
end
validateattributes(index, {'numeric'}, {'row','integer','positive','<=',data.numFrames});
if mod(numel(index),2) ~= 0 || any(index(1:2:end) > index(2:2:end))
    error('请按 [起始帧 终止帧 ...] 成对填写，每段起始帧不得超过终止帧。');
end

raw_index = 1:data.numFrames;
toDelete = [];
for i = 1:2:length(index)
    toDelete = [toDelete, index(i):index(i+1)];
end

deleted_index = setdiff(raw_index, toDelete);

data = fa_filterData_pickedFrames(data, deleted_index);

processDescription = "Fb_filterData_frameDeletion";
processNote = ad_stringCombination("deleted frames: ", index);

%% 在data.analyzedProcess中存储代码运行历史
% 将该处理步骤写入analyzedProcess中
data = aa_addProcess(data, processDescription, processNote);
% 保存处理后的data文件
data = Aa_saveData(data);