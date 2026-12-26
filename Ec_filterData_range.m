%% 代码简介 by weiyi 2025/5/27
% 功能：保留输入的范围内索引（索引指的就是对应ROI的编号，从1开始）的ROI的所有数据
% 输入：index_start / index_end
% 输出：data（仅保留上述索引范围内的相关数据后）

% 注：一般而言，是先运行了G_heatMap和H_plotDFF_traces后，选择需要进行保留的索引；

%% 输入【index_start】和【index_end】
% 输入格式举例：index_start = 2;
% index_start = 41;  % 实测示例
index_start = [];  % 起始ROI编号（含）
% index_end = 84;  % 实测示例
index_end = [];  % 终止ROI编号（含），任一留空则跳过
if isempty(index_start) || isempty(index_end)
    disp('跳过 Ec，请先填写ROI范围。');
    return
end
validateattributes(index_start, {'numeric'}, {'scalar','integer','positive'});
validateattributes(index_end, {'numeric'}, {'scalar','integer','>=',index_start,'<=',numel(data.cellMasks)});

%% 通过输入的起始和终止值，得到需要保留的数据的索引值
index_range = index_start:index_end;

% n为所有的ROI的总数
n = length(data.cellMasks);

% 如果输入的数值过大，会进行报错提醒
if index_end > n
    error('来自Weiyi Ye的友情提示：输入的终止值大于可保留的范围，请检查后重新输入');
end

data = ea_filterData(data, index_range);

processDescription = "Ec_filterData_range";
processNote = sprintf("start: %d, end: %d", index_start, index_end);

%% 在data.analyzedProcess中存储代码运行历史
% 将该处理步骤写入analyzedProcess中
data = aa_addProcess(data, processDescription, processNote);
% 保存处理后的data文件
data = Aa_saveData(data);