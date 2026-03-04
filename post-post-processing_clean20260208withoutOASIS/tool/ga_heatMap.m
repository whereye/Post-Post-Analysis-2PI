function ga_heatMap(dataMatrix, index, frameDuration, whiteLine, figSize, data, colorRange, ...
                    showXYTicks, showColorbar, mapType, xyRatio)
    % 绘制钙信号热图（x轴单位为秒）
    % 增加的功能：
    % ① 是否显示x、y坐标（默认true）
    % ② 是否显示color bar（默认true）
    % ③ colormap类型（默认parula，可选jet, hot, gray等）
    % ④ x:y轴比例（默认[4 3]）

    % 参数默认值处理
    if isempty(index), index = 1:size(dataMatrix, 1); end
    if isempty(frameDuration), frameDuration = [1 size(dataMatrix, 2)];
    else, frameDuration = max(1, frameDuration); end
    if isempty(whiteLine), whiteLine = []; end
    if nargin < 5 || isempty(figSize), figSize = [800 400]; end
    if nargin < 7, colorRange = []; end
    if nargin < 8 || isempty(showXYTicks), showXYTicks = true; end
    if nargin < 9 || isempty(showColorbar), showColorbar = true; end
    if nargin < 10 || isempty(mapType), mapType = 'parula'; end  % 常用的还有'parula', 'jet', 'hot', 'gray', 'viridis'
    if nargin < 11 || isempty(xyRatio), xyRatio = [4 3]; end

    % 时间轴（单位：秒）
    xAxis = (1/data.frameRate) : (1/data.frameRate) : (data.numFrames/data.frameRate);
    xRange = xAxis(frameDuration(1):frameDuration(2));

    % 数据裁剪
    selectedData = dataMatrix(index, frameDuration(1):frameDuration(2));

    % 创建热图
    figure('Position', [500 400 figSize(1) figSize(2)]);
    imagesc(xRange, 1:length(index), selectedData);
    colormap(mapType);  % 使用自定义的 colormap 类型

    % 颜色范围设定
    if ~isempty(colorRange)
        caxis(colorRange);
    end

    % Colorbar 设置
    if showColorbar
        colorbar;
    end

    % 坐标轴设置
    if showXYTicks
        xlabel('Time (s)');
        ylabel('Neuron index');
    else
        set(gca, 'XTick', [], 'YTick', []);
        set(gca, 'XColor', 'none', 'YColor', 'none');
    end

    title('Calcium signal heatmap');
    set(gca, 'YDir');
    pbaspect([xyRatio(1) xyRatio(2) 1]);  % 设置x:y比例

    % 添加白线标记
    hold on;
    for i = 1:length(whiteLine)
        x = whiteLine(i) / data.frameRate;
        if x >= xRange(1) && x <= xRange(end)
            plot([x x], [0.5 size(selectedData, 1)+0.5], 'w--', 'LineWidth', 1.5);
        end
    end
    hold off;

end
