%% 代码简介 by weiyi 2026/2/5
% 功能：基于GCaMP event对数据进行删除和筛选
% 输入：判定的条件（目前暂定为单个神经元event的最小数值）
% 输出：data（删除了上述索引相关数据后）
% 注：一般而言，是先运行了Pa_extractGCaMPevents.m之后，再进行删除；

%% 输入Threshold，当event数量小于等于Threshold时，将该ROI删除
thr_event_count = 2;

index_delete_n = 1;
for i = 1:length(data.GCaMPevent.eventFrame)
    event_count = length(data.GCaMPevent.eventFrame{1,i});
    if event_count <= thr_event_count
        index_delete(index_delete_n) = i;
        index_delete_n = index_delete_n+1;
    end
end
He_plotDFF_traces_afterEd;
%% 排除需要删除的索引值，得到需要保留的数据的索引值
% n为所有的ROI的总数
n = length(data.cellMasks);

index_raw = 1:n;  % 假设 n 已知或已定义
index = setdiff(index_raw, index_delete);  % index_raw 去掉 index_delete 中的数值

data = ea_filterData(data, index);

processDescription = "Ed_filterData_autoByEvent";
processNote = ab_processNoteCombination(index_delete);

%% 在data.analyzedProcess中存储代码运行历史
% 将该处理步骤写入analyzedProcess中
data = aa_addProcess(data, processDescription, processNote);
% 保存处理后的data文件
data = Aa_saveData(data);