%% 代码简介 by weiyi 2025/5/27
% 功能：对所有数据进行手动重新排序
% 输入：data（排序前）
% 输出：data（排序后）

%% 输入手动排序的顺序（排序的策略是从头开始按照如下顺序排，没有提及的索引会按原顺序排在提及索引之后）
% index_rank = [6 7];  % 实测示例
index_rank = [];  % 排在最前面的 ROI 编号，留空则跳过
if isempty(index_rank)
    disp('跳过 Jb，请先填写排在最前面的 ROI 编号。');
    return
end
validateattributes(index_rank, {'numeric'}, {'row','integer','positive','<=',numel(data.cellMasks)});

%% 排序代码
m = length(data.cellMasks);
index_total = 1:m;
index_post = setdiff(index_total, index_rank);
index = [index_rank, index_post];

data = ja_rankData(data, index);

processNote = ad_stringCombination ("rank: ", index_rank);
processDescription = "Jb_rankData_manual";

%% 在data.analyzedProcess中存储代码运行历史
% 将该处理步骤写入analyzedProcess中
data = aa_addProcess(data, processDescription, processNote);
% 保存处理后的data文件
data = Aa_saveData(data);