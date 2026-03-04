function oc_individualROI_subplot(data, showColorbar, colorMapType, colorLimits, lineWidth, index)
    % 简化版：用于拼图显示在当前subplot中
    if nargin < 2 || isempty(showColorbar), showColorbar = true; end
    if nargin < 3 || isempty(colorMapType), colorMapType = 'turbo'; end
    if nargin < 4 || isempty(colorLimits), colorLimits = [0, 1]; end

    coordinates = data.maskCoordinates;
    corrMatrix = data.correlationIndex;
    n = size(coordinates, 1);
    cmap = feval(colorMapType, 256);

    % 构建边列表
    edgeList = [];
    for j = 1:n
        edgeList(end+1, :) = [index, j, corrMatrix(index, j)];
    end
    [~, sortIdx] = sort(edgeList(:, 3), 'ascend');
    edgeList = edgeList(sortIdx, :);

    % 当前 subplot 绘图
    hold on;
    axis equal off;

    for k = 1:size(edgeList, 1)
        i = edgeList(k, 1);
        j = edgeList(k, 2);
        corrVal = edgeList(k, 3);

        corrVal_clamped = max(min(corrVal, colorLimits(2)), colorLimits(1));
        normVal = (corrVal_clamped - colorLimits(1)) / (colorLimits(2) - colorLimits(1));
        colorIdx = round(normVal * (size(cmap, 1) - 1)) + 1;
        color = cmap(colorIdx, :);

        x = [coordinates(i, 1), coordinates(j, 1)];
        y = [coordinates(i, 2), coordinates(j, 2)];
        plot(x, y, '-', 'Color', color, 'LineWidth', lineWidth);
    end
end
