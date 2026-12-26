function qe_wholeFrameMap(dataMatrix, figSize, colorRange, ...
    showColorbar, xyRatio, mapType, showAxisTicks, showAxisLabels)

    % 设置默认参数
    if nargin < 4 || isempty(showColorbar), showColorbar = true; end
    if nargin < 5 || isempty(xyRatio), xyRatio = 1; end
    if nargin < 6 || isempty(mapType), mapType = 'jet'; end  % 常用colormap包括: 'jet', 'parula', 'hot', 'cool', 'turbo'
    if nargin < 7 || isempty(showAxisTicks), showAxisTicks = true; end
    if nargin < 8 || isempty(showAxisLabels), showAxisLabels = false; end

    % 创建图形
    figure('Position', [800 300 figSize(1) figSize(2)]);
    if isempty(colorRange)
        imagesc(dataMatrix);
    else
        imagesc(dataMatrix, [colorRange(1), colorRange(2)]);
    end

    % 应用 colormap
    colormap(mapType);

    % 设置 axis 比例
    axis equal;
    daspect([1 1 1]);  % 保持像素比例
    pbaspect([1 xyRatio 1]);  % 控制x:y比例

    % 显示或隐藏 colorbar
    if showColorbar
        colorbar;
    end

    % 设置坐标轴显示
    ax = gca;

    if showAxisTicks
        ax.XTickMode = 'auto';
        ax.YTickMode = 'auto';
        ax.XColor = 'k';
        ax.YColor = 'k';
    else
        ax.XTick = [];
        ax.YTick = [];
        ax.XColor = 'none';
        ax.YColor = 'none';
    end

    % 显示或隐藏坐标轴标签
    if showAxisLabels
        xlabel('X Axis');
        ylabel('Y Axis');
    else
        xlabel('');
        ylabel('');
    end
end
