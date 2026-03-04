function index = jc_sortIndex_withoutThreshold(rawData, duration)
    % 输入：
    % rawData: n×N 的double，n为ROI数量，N为帧数
    % duration: [startFrame endFrame]，分析的时间段

    % 获取ROI数量
    numROIs = size(rawData, 1);

    % 截取分析区间的数据
    dataSegment = rawData(:, duration(1):duration(2));

    % 初始化最大值出现时间记录
    maxIdx = zeros(1, numROIs);

    for i = 1:numROIs
        thisTrace = dataSegment(i, :);
        [~, maxIdx(i)] = max(thisTrace);  % 找出最大值的位置（相对当前区间）
    end

    % 按最大值出现的时间点排序（从早到晚）
    [~, sortedOrder] = sort(maxIdx, 'ascend');

    % 输出排序后的索引
    index = sortedOrder;
end
