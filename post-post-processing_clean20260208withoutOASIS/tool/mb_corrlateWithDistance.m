function data = mb_corrlateWithDistance(data)
    % 从data中读取两个矩阵
    D = data.maskDistance;        % ROI之间的距离矩阵 (n×n)
    C = data.correlationIndex;    % ROI之间的相关系数矩阵 (n×n)

    % 获取ROI数量
    n = size(D, 1);
    
    % 预分配空间：总共 n*(n-1)/2 个有效组合
    numPairs = n * (n - 1) / 2;
    corrWithDistance = zeros(numPairs, 2);
    
    % 填充矩阵：仅使用上三角（不含对角线）
    idx = 1;
    for i = 1:n-1
        for j = i+1:n
            corrWithDistance(idx, 1) = D(i, j);  % 距离
            corrWithDistance(idx, 2) = C(i, j);  % 相关性
            idx = idx + 1;
        end
    end

    % 按照第一列（距离）从小到大排序
    corrWithDistance = sortrows(corrWithDistance, 1);

    % 将结果写入data
    data.corrWithDistance = corrWithDistance;
    
    % 设置不同的 bin 宽度
    binWidths = [25, 50, 100];
    maxDistance = 700;

    % 初始化结果结构体
    data.corrPer25 = [];
    data.corrPer50 = [];
    data.corrPer100 = [];

    % 获取距离和相关性数据
    distances = corrWithDistance(:,1);
    correlations = corrWithDistance(:,2);

    % 循环生成每种分段方式的数据
    for i = 1:length(binWidths)
        binWidth = binWidths(i);
        edges = 0:binWidth:maxDistance;
        numBins = length(edges) - 1;

        % 临时 cell 存储每个 bin 内的数据
        corrBins = cell(1, numBins);

        % 将数据按照距离分配到对应的 bin
        for k = 1:numBins
            inRange = distances >= edges(k) & distances < edges(k+1);
            corrBins{k} = correlations(inRange);
        end

        % 获取最长 bin 的长度用于 NaN 补齐
        maxLen = max(cellfun(@length, corrBins));

        % 构造矩阵并 NaN 填充
        corrMatrix = NaN(maxLen, numBins);
        for k = 1:numBins
            len = length(corrBins{k});
            if len > 0
                corrMatrix(1:len, k) = corrBins{k};
            end
        end

        % 存入对应变量
        switch binWidth
            case 25
                data.corrPer25 = corrMatrix;
            case 50
                data.corrPer50 = corrMatrix;
            case 100
                data.corrPer100 = corrMatrix;
        end
    end



end
