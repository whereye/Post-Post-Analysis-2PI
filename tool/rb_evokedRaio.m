function data = rb_evokedRaio(data)
% rb_evokedRaio
% 计算每个刺激时间点下，有响应神经元占总神经元数量的比例
%
% 输入：
%   data.evokedNeuron.hasEvent
%       neuronNum × stimNum logical/double
%       每一行代表一个神经元
%       每一列代表一个刺激时间点
%       1 / true 表示该神经元在该刺激窗口内有 event
%
% 输出：
%   data.evokedNeuron.responsiveNeuronCount
%       1 × stimNum double
%       每个刺激点下有响应神经元的数量
%
%   data.evokedNeuron.responsiveNeuronRatio
%       1 × stimNum double
%       每个刺激点下有响应神经元的比例，单位为 %
%
%   data.evokedNeuron.totalNeuronNum
%       神经元总数

    %% ========== 基础检查 ==========
    if ~isfield(data, 'evokedNeuron') || ~isfield(data.evokedNeuron, 'hasEvent')
        error('data 中缺少 data.evokedNeuron.hasEvent，请先运行 ra_evokedNeuronExtract。');
    end

    hasEvent = data.evokedNeuron.hasEvent;

    %% ========== 获取神经元数量和刺激数量 ==========
    [neuronNum, stimNum] = size(hasEvent);

    %% ========== 计算每个刺激点响应的神经元数量 ==========
    responsiveNeuronCount = sum(hasEvent, 1);

    %% ========== 计算响应比例，单位为百分比 ==========
    responsiveNeuronRatio = responsiveNeuronCount ./ neuronNum * 100;

    %% ========== 存入 data.evokedNeuron ==========
    data.evokedNeuron.totalNeuronNum = neuronNum;
    data.evokedNeuron.stimNum = stimNum;
    data.evokedNeuron.responsiveNeuronCount = responsiveNeuronCount;
    data.evokedNeuron.responsiveNeuronRatio = responsiveNeuronRatio;

end