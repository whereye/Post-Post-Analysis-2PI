%% 代码简介（该代码直接运行即可，没有需要输入的参数） by Weiyi 2025/5/27
% 功能：通过计算轮廓各个像素点的绝对坐标平均值，得到该ROI的中心坐标；
% 输入：data.cellMasks，即在post-processing代码中的步骤B圈选的ROI的轮廓数据；
% 输出：data.maskCoordinates，即各个ROI的坐标，不改变索引顺序；

%% 运行执行功能的代码

% 确保 data.cellMasks 存在
if ~isfield(data, 'cellMasks')
    error('data.cellMasks 未定义');
end

% 初始化
numROIs = length(data.cellMasks);           % ROI 个数
maskCoordinates = zeros(numROIs, 2);        % 预分配 n×2 矩阵

% 遍历每一个 ROI，计算其中心点坐标
for i = 1:numROIs
    mask = data.cellMasks{i};              % 当前 ROI 的边缘坐标 m×2
    if ~isempty(mask) && size(mask, 2) == 2
        x_center = mean(mask(:, 1));       % x 坐标均值
        y_center = mean(mask(:, 2));       % y 坐标均值
        maskCoordinates(i, :) = [x_center, y_center];
    else
        maskCoordinates(i, :) = [NaN, NaN];  % 如果格式错误则填NaN
    end
end

%% 在data.analyzedProcess中存储代码运行历史

% 设置写入analyzedProcess中的处理详情
data.maskCoordinates = maskCoordinates;
processDescription = "Ca_maskCoordinates";
processNote = "-";

% 将该处理步骤写入analyzedProcess中
data = aa_addProcess(data, processDescription, processNote);
% 保存处理后的data文件
data = Aa_saveData(data);

