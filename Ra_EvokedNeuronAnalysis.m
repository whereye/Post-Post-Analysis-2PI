%% Ra_EvokedNeuronAnalysis
% 用于判断神经元是否对特定刺激有 event 响应

stim_point =[505 1001 1504 2007]; % 此处输入刺激的具体frame数值

% 设置选定查找是否有响应的区间范围
before_frame = -2;  % 刺激前的帧数，为响应区间起始点
after_frame  = 25; % 刺激后的帧数，为响应区间的终点


data = ra_evokedNeuronExtract(data, stim_point, before_frame, after_frame);
data = rb_evokedRaio(data);

processDescription = "Ra_EvokedNeuronAnalysis";
stim_note = ad_stringCombination ("stim_point: ",stim_point);
processNote = stim_note;

%% 在data.analyzedProcess中存储代码运行历史
% 将该处理步骤写入analyzedProcess中
data = aa_addProcess(data, processDescription, processNote);
% 保存处理后的data文件
data = Aa_saveData(data);