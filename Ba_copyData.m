%% 代码简介（该代码直接运行即可，没有需要输入的参数） by Weiyi 2025/5/27
% 功能1：在data中写入一个analyzedProcess，用于存放所有针对该data的处理过程记录；
% 功能2：复制所有的原始数据，并保存至Aa中所标明的xxx.mat中。
% 输入：将原始数据的mat文件放置在工作区，即工作区为一个1×1 的struct，名称为data；
% 输出：当前文件夹内输出一个xxxx.mat


%% 在data.analyzedProcess中存储代码运行历史
% 设置写入analyzedProcess中的处理详情
processDescription = "Ba_copyData";
processNote = "-";

% 将该处理步骤写入analyzedProcess中
data = aa_addProcess(data, processDescription, processNote);
% 保存处理后的data文件
data = Aa_saveData(data);
