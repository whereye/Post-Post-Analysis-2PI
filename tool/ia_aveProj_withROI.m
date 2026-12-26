function ia_aveProj_withROI(data, roiColor, roiLineWidth, figSize, colorRange, ...
                             showXYTicks, showColorbar, xyRatio)

    % 默认参数设置
    if nargin < 2 || isempty(roiColor), roiColor = 'w'; end
    if nargin < 3 || isempty(roiLineWidth), roiLineWidth = 1; end
    if nargin < 4 || isempty(figSize), figSize = [600, 600]; end
    if nargin < 5 || isempty(colorRange), colorRange = [0, 1]; end
    if nargin < 6 || isempty(showXYTicks), showXYTicks = false; end
    if nargin < 7 || isempty(showColorbar), showColorbar = false; end
    if nargin < 8 || isempty(xyRatio), xyRatio = [1 1]; end

    % 步骤1：归一化投影图像
    ave_proj = data.avg_projection;
    maxVal = max(ave_proj(:));
    norAveProjection = ave_proj / maxVal;
    data.norAveProjection = norAveProjection;

    % 步骤2：自定义 colormap：黑→绿
    cmap = [linspace(0,0,256)', linspace(0,1,256)', linspace(0,0,256)'];

    % 步骤3：绘图
    figure('Position', [500, 300, figSize(1), figSize(2)]);
    imagesc(norAveProjection, colorRange);
    colormap(cmap);
    axis image;
    daspect([xyRatio(1), xyRatio(2), 1]);  % 设置 x/y 比例
    if ~showXYTicks
        set(gca, 'XColor', 'none', 'YColor', 'none');
    end
    if showColorbar
        colorbar;
    end

    % 步骤4：绘制所有 ROI 边界
    hold on;
    for i = 1:length(data.cellMasks)
        roi = data.cellMasks{i};
        plot(roi(:,1), roi(:,2), '-', 'Color', roiColor, 'LineWidth', roiLineWidth);
    end
    hold off;
end
