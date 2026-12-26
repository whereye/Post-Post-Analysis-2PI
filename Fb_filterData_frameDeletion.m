%% 代码简介 by weiyi 2026/2/4
% 功能：删除输入的帧率范围内的数据
% 输入：索引集[a b c d ...]，单数列为删除的起始，偶数列为删除的终止
% 输出：data（仅保留上述帧数范围内的相关数据后）

%% 输入【index_start】和【index_end】
% 输入格式举例：index_start = 2;
index = [93 143 305 361 833 902 1547 1617];

raw_index = 1:data.numFrames;
toDelete = [];
for i = 1:2:length(index)
    toDelete = [toDelete, index(i):index(i+1)];
end

deleted_index = setdiff(raw_index, toDelete);

data = fa_filterData_pickedFrames(data, deleted_index);

processDescription = "Fb_filterData_frameDeletion";
% processNote = sprintf("start: %d, end: %d", index_start, index_end);

%% 在data.analyzedProcess中存储代码运行历史
% 将该处理步骤写入analyzedProcess中
data = aa_addProcess(data, processDescription, processNote);
% 保存处理后的data文件
data = Aa_saveData(data);