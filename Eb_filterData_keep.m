%% 代码简介 by weiyi 2025/5/27
% 功能：保留选中索引（索引指的就是对应ROI的编号，从1开始）的ROI的所有数据
% 输入：index = []
% 输出：data（仅保留上述索引相关数据后）

% 注：一般而言，是先运行了G_heatMap和H_plotDFF_traces后，选择需要进行保留的索引；

%% 输入参数【index】为需要保留的ROI的索引值
% 输入格式举例：index = [2 3 5 7 11 13 17 19 23 29];
% index = 1:50;  % 实测示例
index = [];  % 要保留的 ROI 编号，留空则跳过
if isempty(index)
    disp('跳过 Eb，请先填写要保留的 ROI 编号。');
    return
end
validateattributes(index, {'numeric'}, {'row','integer','positive','<=',numel(data.cellMasks)});

%% 运行保留所述索引值的代码，并将处理的过程写入到analyzedProcess中
data = ea_filterData(data, index);

processDescription = "Eb_filterData_keep";
processNote = ab_processNoteCombination(index);

%% 在data.analyzedProcess中存储代码运行历史
% 将该处理步骤写入analyzedProcess中
data = aa_addProcess(data, processDescription, processNote);
% 保存处理后的data文件
data = Aa_saveData(data);