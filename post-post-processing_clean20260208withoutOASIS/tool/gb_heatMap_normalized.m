function gb_heatMap_normalized(dataMatrix, index, frameDuration, whiteLine, figSize, ...
                               data, colorRange, showXYTicks, showColorbar, mapType, xyRatio)
    % 绘制归一化钙信号热图（x轴为秒）
    % 新增功能：
    % - 可控制是否显示坐标轴和 colorbar
    % - 支持自定义 colormap
    % - 支持设置 x:y 轴比例

    % 参数默认值处理
    if isempty(index), index = 1:size(dataMatrix, 1); end
    if isempty(frameDuration), frameDuration = [1 size(dataMatrix, 2)];
    else, frameDuration = max(1, frameDuration); end
    if isempty(whiteLine), whiteLine = []; end
    if nargin < 5 || isempty(figSize), figSize = [800 400]; end
    if nargin < 7, colorRange = []; end
    if nargin < 8 || isempty(showXYTicks), showXYTicks = true; end
    if nargin < 9 || isempty(showColorbar), showColorbar = true; end
    if nargin < 10 || isempty(mapType), mapType = 'parula'; end
    if nargin < 11 || isempty(xyRatio), xyRatio = [4 3]; end

    % 时间轴（单位：秒）
    xAxis = (1/data.frameRate) : (1/data.frameRate) : (data.numFrames/data.frameRate);
    xRange = xAxis(frameDuration(1):frameDuration(2));

    % 归一化处理
    normalizedData = zeros(size(dataMatrix));
    for i = 1:size(dataMatrix, 1)
        maxVal = max(dataMatrix(i,:));
        if maxVal > 0
            normalizedData(i,:) = dataMatrix(i,:) / maxVal;
        else
            normalizedData(i,:) = dataMatrix(i,:);
        end
    end

    % 数据裁剪
    selectedData = normalizedData(index, frameDuration(1):frameDuration(2));

    % 绘制热图
    figure('Position', [500 400 figSize(1) figSize(2)]);
    imagesc(xRange, 1:length(index), selectedData);
    colormap(mapType);

    % colorbar
    if showColorbar
        colorbar;
    end

    % 色标范围
    if ~isempty(colorRange)
        caxis(colorRange);
    end

    % 坐标轴设置
    if showXYTicks
        xlabel('Time (s)');
        ylabel('Neuron index');
    else
        set(gca, 'XTick', [], 'YTick', []);
        set(gca, 'XColor', 'none', 'YColor', 'none');
    end

%     title('Normalized calcium signal heatmap');
    set(gca, 'YDir');
    pbaspect([xyRatio(1) xyRatio(2) 1]);

    % 添加白线
    hold on;
    for i = 1:length(whiteLine)
        x = whiteLine(i) / data.frameRate;
        if x >= xRange(1) && x <= xRange(end)
            plot([x x], [0.5 size(selectedData, 1)+0.5], 'w--', 'LineWidth', 1.5);
        end
    end
    hold off;

end
