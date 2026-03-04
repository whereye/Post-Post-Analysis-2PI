%% 代码简介（该代码无参数输入，直接运行即可） by weiyi 2025/5/27
% 功能：计算每一个ROI彼此间的距离
% 输入：data
% 输出：data

data = la_calculateDistance(data);

processDescription = "La_calculateDistance";
processNote = "-";

%% 在data.analyzedProcess中存储代码运行历史
% 将该处理步骤写入analyzedProcess中
data = aa_addProcess(data, processDescription, processNote);
% 保存处理后的data文件
data = Aa_saveData(data);