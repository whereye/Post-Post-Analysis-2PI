
type = 4;  % [1] F0   [2] dF   [3] dFF   [4] smoothedDFF

% F0_name = qd_fileNameCombination(F0_duration, "F0 ");
% dF_name = qd_fileNameCombination(dF_duration, "dF ");
% dFF_name = F0_name+dF_name+"dFF";
% smoothedDFF_name = F0_name+dF_name+"smoothedDFF";
if type == 1
    dataMatrix = data.F0;
%     filename = F0_name;
elseif type == 2
    dataMatrix = data.dF;
%     filename = dF_name;
elseif type == 3
    dataMatrix = data.dFF;
%     filename = dFF_name;
elseif type == 4
    dataMatrix = data.smoothedDFF;
%     filename = smoothedDFF_name;
end

%% 输入参数
figSize = [600 600];
% colorRange = [0 20];  % 实测示例
colorRange = [];  % [] 由图像数据自动确定
showColorbar = false;
xyRatio = 1;
mapType = 'jet'; % 常用colormap包括: 'jet', 'parula', 'hot', 'cool', 'turbo'
showAxisTicks = false;
showAxisLabels = true;

%% 保存图片和执行代码
format = 'png';
resolution = 300;

qe_wholeFrameMap(dataMatrix, figSize, colorRange, showColorbar, xyRatio, mapType, showAxisTicks, showAxisLabels)
% ac_saveFigure(filename, format, resolution);

