function oa_corrLineWithROI(data, showColorbar, colorMapType, colorLimits, lineWidth)
    % ✅ 默认参数处理
    if nargin < 2 || isempty(showColorbar)
        showColorbar = true;
    end
    if nargin < 3 || isempty(colorMapType)
        colorMapType = 'turbo';
    end
    if nargin < 4 || isempty(colorLimits)
        colorLimits = [0, 1];
    end

    % ✅ 字段检查
    if ~isfield(data, 'maskCoordinates') || ~isfield(data, 'correlationIndex')
        error('输入 data 必须包含 maskCoordinates 和 correlationIndex 字段');
    end

    coordinates = data.maskCoordinates;      % n x 2
    corrMatrix = data.correlationIndex;      % n x n
    n = size(coordinates, 1);
    cmap = feval(colorMapType, 256);         % ✅ 使用动态 colormap 类型

    % ✅ 构建边列表：i, j, corrVal
    edgeList = [];
    for i = 1:n
        for j = i+1:n
            corrVal = corrMatrix(i, j);
            edgeList(end+1, :) = [i, j, corrVal]; %#ok<AGROW>
        end
    end

    % ✅ 按照相关值从低到高排序，保证高相关线在上方
    [~, sortIdx] = sort(edgeList(:, 3), 'ascend');
    edgeList = edgeList(sortIdx, :);

    % ✅ 绘图
    figure('Color', 'w');
    hold on;
    axis equal;
    axis off;

    for k = 1:size(edgeList, 1)
        i = edgeList(k, 1);
        j = edgeList(k, 2);
        corrVal = edgeList(k, 3);

        % ✅ 将 corrVal 映射到颜色索引
        corrVal_clamped = max(min(corrVal, colorLimits(2)), colorLimits(1));
        normVal = (corrVal_clamped - colorLimits(1)) / (colorLimits(2) - colorLimits(1));
        colorIdx = round(normVal * (size(cmap, 1) - 1)) + 1;
        color = cmap(colorIdx, :);

        % ✅ 画线
        x = [coordinates(i, 1), coordinates(j, 1)];
        y = [coordinates(i, 2), coordinates(j, 2)];
        plot(x, y, '-', 'Color', color, 'LineWidth', lineWidth);
    end

    % ✅ 可选显示 colorbar
    if showColorbar
        colormap(cmap);
        c = colorbar;
        c.Label.String = 'Correlation Coefficient';
        caxis(colorLimits);
    end

end
