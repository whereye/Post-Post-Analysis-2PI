function data = ra_evokedNeuronExtract(data, stim_point, before_frame, after_frame)
% ra_evokedNeuronExtract
% 判断每个神经元在每个刺激时间窗内是否存在 GCaMP event
%
% 输入：
%   data          : 结构体，要求其中包含 data.GCaMPevent.eventFrame
%   stim_point    : 1 × m double，每个刺激发生的 frame
%   before_frame  : 起点 = 刺激帧 - before_frame，负数表示延后开始
%   after_frame   : 刺激后纳入分析的 frame 数
%
% 输出：
%   data.evokedNeuron
%
% 输出字段：
%   data.evokedNeuron.stim_point
%   data.evokedNeuron.before_frame
%   data.evokedNeuron.after_frame
%   data.evokedNeuron.eventCount
%       n × m double
%       n = 神经元数量
%       m = 刺激点数量
%       每个元素表示：该神经元在该刺激窗口内 event 的数量
%
%   data.evokedNeuron.hasEvent
%       n × m logical
%       每个元素表示：该神经元在该刺激窗口内是否至少有一个 event

    %% ========== 基础检查 ==========
    if ~isfield(data, 'GCaMPevent') || ~isfield(data.GCaMPevent, 'eventFrame')
        error('data 中缺少 data.GCaMPevent.eventFrame，无法进行 evoked neuron 分析。');
    end

    eventFrame = data.GCaMPevent.eventFrame;

    % 神经元数量
    neuronNum = length(eventFrame);

    % 刺激次数
    stimNum = length(stim_point);

    %% ========== 初始化输出结构体 ==========
    data.evokedNeuron = struct();

    data.evokedNeuron.stim_point   = stim_point;
    data.evokedNeuron.before_frame = before_frame;
    data.evokedNeuron.after_frame  = after_frame;

    % 每个神经元 × 每个刺激窗口内的 event 数量
    data.evokedNeuron.eventCount = zeros(neuronNum, stimNum);

    % 每个神经元 × 每个刺激窗口内是否有 event
    data.evokedNeuron.hasEvent = false(neuronNum, stimNum);

    % 记录每个 stimulus 对应的分析窗口
    data.evokedNeuron.start_frame = zeros(1, stimNum);
    data.evokedNeuron.end_frame   = zeros(1, stimNum);

    %% ========== 遍历每个刺激时间点 ==========
    for s = 1:stimNum

        timePoint = stim_point(s);

        start_frame = timePoint - before_frame;
        end_frame   = timePoint + after_frame;

        % 防止 start_frame 小于 1
        start_frame = max(1, start_frame);

        data.evokedNeuron.start_frame(s) = start_frame;
        data.evokedNeuron.end_frame(s)   = end_frame;

        %% ========== 遍历每个神经元 ==========
        for n = 1:neuronNum

            thisEventFrame = eventFrame{n};

            % 如果该神经元没有 event，则跳过，保持 0 / false
            if isempty(thisEventFrame)
                continue;
            end

            % 找到该神经元 eventFrame 中落在当前刺激窗口内的 event
            inWindow = thisEventFrame >= start_frame & thisEventFrame <= end_frame;

            % 统计数量
            eventCount = sum(inWindow);

            % 写入结果
            data.evokedNeuron.eventCount(n, s) = eventCount;
            data.evokedNeuron.hasEvent(n, s)   = eventCount > 0;
        end
    end

end