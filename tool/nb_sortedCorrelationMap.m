function nb_sortedCorrelationMap(dataMatrix, figSize, colorRange, ...
    showColorbar, xyRatio, mapType, showAxisTicks, showAxisLabels, doSort)

    % 设置默认参数
    if nargin < 4 || isempty(showColorbar), showColorbar = true; end
    if nargin < 5 || isempty(xyRatio), xyRatio = 1; end
    if nargin < 6 || isempty(mapType), mapType = 'jet'; end
    if nargin < 7 || isempty(showAxisTicks), showAxisTicks = true; end
    if nargin < 8 || isempty(showAxisLabels), showAxisLabels = false; end
    if nargin < 9 || isempty(doSort), doSort = true; end  % 新增：是否进行排序

    % ✅ 对矩阵进行排序（按平均值从大到小排序）
    if doSort
        rowMean = nanmean(dataMatrix, 2);  % 每一行的均值
        colMean = nanmean(dataMatrix, 1);  % 每一列的均值

        [~, rowOrder] = sort(rowMean, 'descend');
        [~, colOrder] = sort(colMean, 'descend');

        dataMatrix = dataMatrix(rowOrder, colOrder);
    end

    % ✅ 创建图形并绘制
    figure('Position', [800 300 figSize(1) figSize(2)]);
    imagesc(dataMatrix, [colorRange(1), colorRange(2)]);
    colormap(mapType);

    % 设置比例
    axis equal;
    daspect([1 1 1]);
    pbaspect([1 xyRatio 1]);

    % Colorbar 控制
    if showColorbar
        colorbar;
    end

    % 坐标轴设置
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

    % 坐标轴标签
    if showAxisLabels
        xlabel('X Axis');
        ylabel('Y Axis');
    else
        xlabel('');
        ylabel('');
    end
end
