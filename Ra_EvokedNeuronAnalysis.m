%% Ra_EvokedNeuronAnalysis
% 用于判断神经元是否对特定刺激有 event 响应

% stim_point = [505 1001 1504 2007];  % 实测示例
stim_point = [];  % 刺激发生的帧编号

% 设置选定查找是否有响应的区间范围
% before_frame = -2;  % 实测示例
before_frame = [];  % 起点 = 刺激帧减去此值。填 2 表示提前 2 帧，填 -2 表示延后 2 帧
% after_frame = 25;  % 实测示例
after_frame = [];  % 终点 = 刺激帧加上此值，含终点
if isempty(stim_point) || isempty(before_frame) || isempty(after_frame)
    disp('跳过 Ra，请先填写刺激帧列表及窗口参数。');
    return
end
validateattributes(stim_point, {'numeric'}, {'vector','integer','positive'});
validateattributes(before_frame, {'numeric'}, {'scalar','integer'});
validateattributes(after_frame, {'numeric'}, {'scalar','integer'});
if -before_frame > after_frame
    error('响应窗口起点晚于终点，请检查 before_frame 的正负号。');
end
if isfield(data,'numFrames') && any(stim_point > data.numFrames)
    error('刺激帧编号超出记录范围。');
end
stim_point = stim_point(:).';


data = ra_evokedNeuronExtract(data, stim_point, before_frame, after_frame);
data = rb_evokedRaio(data);

processDescription = "Ra_EvokedNeuronAnalysis";
stim_note = ad_stringCombination ("stim_point: ",stim_point);
processNote = stim_note + sprintf(" | before_frame: %d | after_frame: %d", before_frame, after_frame);

%% 在data.analyzedProcess中存储代码运行历史
% 将该处理步骤写入analyzedProcess中
data = aa_addProcess(data, processDescription, processNote);
% 保存处理后的data文件
data = Aa_saveData(data);