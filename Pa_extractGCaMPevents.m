
dataMatrix = data.DFF;
% dataMatrix = data.oasis.denoisedF;
% 实测示例：c = 2; minFrames = 3; maxFrames = 70;
% 不改动既有检测方法。留空时沿用当前版本的算法设置，单位为帧。
c = [];          % 阈值倍数
minFrames = [];  % 连续超阈值的最短帧数（含）
maxFrames = [];  % 连续超阈值的最长帧数（含）
if isempty(c), c = 2; end
if isempty(minFrames), minFrames = 3; end
if isempty(maxFrames), maxFrames = 70; end
validateattributes(c, {'numeric'}, {'scalar','real','finite','nonnegative'});
validateattributes(minFrames, {'numeric'}, {'scalar','integer','positive'});
validateattributes(maxFrames, {'numeric'}, {'scalar','integer','>=',minFrames});
% data.GCaMPevent = pa_extractGCaMPevents(data, c, dataMatrix, minFrames, maxFrames);
data.GCaMPevent = pa_extractGCaMPevents_MAD_MAD(data, c, dataMatrix, minFrames, maxFrames);
% data.GCaMPevent = pa_extractGCaMPevents_Mean_MAD(data, c, dataMatrix, minFrames, maxFrames);
data = pb_analyzeEvent(data);
Hb_plotEVent;