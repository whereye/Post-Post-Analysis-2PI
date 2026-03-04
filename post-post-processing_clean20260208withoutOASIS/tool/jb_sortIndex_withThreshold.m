function index = jb_sortIndex_withThreshold(rawData, duration, threshold)
    % 输入：
    % rawData: n×N 的double，n为ROI数量，N为帧数
    % duration: [startFrame endFrame]，分析的时间段
    % threshold: 判定阈值

    % 获取ROI数量
    numROIs = size(rawData, 1);

    % 截取分析区间的数据
    dataSegment = rawData(:, duration(1):duration(2));

    % 初始化两个索引列表
    idx_threshold = [];    % 第一次超过阈值的时间点（用于第一类排序）
    idx_max = [];          % 最大值时间点（用于第二类排序）

    group1 = [];  % ROI索引，存在超过threshold的
    group2 = [];  % ROI索引，全部低于threshold的

    % 分类计算
    for i = 1:numROIs
        thisTrace = dataSegment(i, :);
        above = find(thisTrace > threshold, 1, 'first');

        if ~isempty(above)
            group1(end+1) = i;                      % 属于第1类
            idx_threshold(end+1) = above;           % 记录第一次超过的位置
        else
            group2(end+1) = i;                      % 属于第2类
            [~, maxIdx] = max(thisTrace);           % 记录最大值的位置
            idx_max(end+1) = maxIdx;
        end
    end

    % 对 group1 按第一次超过threshold的时间排序
    [~, sort1] = sort(idx_threshold, 'ascend');
    sorted_group1 = group1(sort1);

    % 对 group2 按最大值时间排序
    [~, sort2] = sort(idx_max, 'ascend');
    sorted_group2 = group2(sort2);

    % 合并两个排序
    index = [sorted_group1, sorted_group2];
end
