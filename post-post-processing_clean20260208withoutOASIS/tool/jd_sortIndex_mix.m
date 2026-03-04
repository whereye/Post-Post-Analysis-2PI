function index = jd_sortIndex_mix(rawData, duration, threshold)
    % rawData: n x N double
    % duration: [startFrame endFrame]
    % threshold: scalar

    % 获取ROI数量
    numROIs = size(rawData, 1);

    % 截取时间段内的数据
    dataSegment = rawData(:, duration(1):duration(2));
    relativeFrames = duration(1):duration(2);  % 绝对帧数索引

    % 初始化数组，存储每个ROI的“排序基准帧位置”
    sortFrame = zeros(1, numROIs);

    for i = 1:numROIs
        trace = dataSegment(i, :);

        % 查找是否有值大于threshold
        aboveThreshIdx = find(trace > threshold, 1);

        if ~isempty(aboveThreshIdx)
            % 如果有，记录第一次超过阈值的帧位置（绝对帧位置）
            sortFrame(i) = relativeFrames(aboveThreshIdx);
        else
            % 否则，找最大值的帧位置
            [~, maxIdx] = max(trace);
            sortFrame(i) = relativeFrames(maxIdx);
        end
    end

    % 排序
    [~, index] = sort(sortFrame, 'ascend');
end
