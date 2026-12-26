%% 代码简介 by weiyi 2025/5/27
% 功能：删除选中索引（索引指的就是对应ROI的编号，从1开始）的ROI的所有数据
% 输入：index_delete = []
% 输出：data（删除了上述索引相关数据后）

% 注：一般而言，是先运行了G_heatMap和H_plotDFF_traces后，选择需要进行删除的索引；

%% 输入参数【index_delete】为需要删除的ROI的索引值
% index_delete = [22 27 28 31 32];  % 实测示例
index_delete = [];  % 要删除的 ROI 编号，留空则跳过
if isempty(index_delete)
    disp('跳过 Ea，请先填写要删除的 ROI 编号。');
    return
end
validateattributes(index_delete, {'numeric'}, {'row','integer','positive','<=',numel(data.cellMasks)});
% 此处会自动运行He功能，He会自动调用工作区的index_delete（即上方输入的）
% 会在删除该ROI之前，在原图中标注出该ROI，用于后续核对是否删除正确
He_plotDFF_traces_afterEd;

%% 排除需要删除的索引值，得到需要保留的数据的索引值
% n为所有的ROI的总数
n = length(data.cellMasks);

index_raw = 1:n;  % 假设 n 已知或已定义
index = setdiff(index_raw, index_delete);  % index_raw 去掉 index_delete 中的数值

data = ea_filterData(data, index);

processDescription = "Ea_filterData_delete";
processNote = ab_processNoteCombination(index_delete);

%% 在data.analyzedProcess中存储代码运行历史
% 将该处理步骤写入analyzedProcess中
data = aa_addProcess(data, processDescription, processNote);
% 保存处理后的data文件
data = Aa_saveData(data);