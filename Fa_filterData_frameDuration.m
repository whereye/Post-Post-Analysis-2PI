%% 代码简介 by weiyi 2025/5/27
% 功能：保留输入的帧数范围内的相关数据
% 输入：index_start 开始保留的帧数/ index_end 结束保留的帧数
% 输出：data（仅保留上述帧数范围内的相关数据后）

%% 输入【index_start】和【index_end】
% 输入格式举例：index_start = 2;
% index_start = 700;  % 实测示例
index_start = [];  % 起始帧编号（含）
% index_end = 1200;  % 实测示例
index_end = [];  % 终止帧编号（含），任一留空则跳过
if isempty(index_start) || isempty(index_end)
    disp('跳过 Fa，请先填写帧范围。');
    return
end
validateattributes(index_start, {'numeric'}, {'scalar','integer','positive'});
validateattributes(index_end, {'numeric'}, {'scalar','integer','>=',index_start,'<=',data.numFrames});

%% 通过输入的起始和终止值，得到需要保留的数据的索引值
index_range = index_start:index_end;

data = fa_filterData_pickedFrames(data, index_range);

processDescription = "Fa_filterData_frameDuration";
processNote = sprintf("start: %d, end: %d", index_start, index_end);

%% 在data.analyzedProcess中存储代码运行历史
% 将该处理步骤写入analyzedProcess中
data = aa_addProcess(data, processDescription, processNote);
% 保存处理后的data文件
data = Aa_saveData(data);