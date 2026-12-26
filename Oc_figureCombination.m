%% 输入参数
showColorbar = false;
colorMapType = 'turbo';  % 可选 colormap 类型
colorLimits = [0, 0.5];
lineWidth = 1;

format = 'png';          % 保存图片格式
resolution = 300;

a = 4;  % 拼图的行数
b = 11;  % 拼图的列数，a*b要>=ROI个数
total_ROIs = 44;

% 新建一个图窗用于拼图
figure('Color', 'w', 'Position', [100, 100, 1600, 1000]);
tiledlayout(a, b, 'Padding', 'compact', 'TileSpacing', 'compact');

for ROI_index = 1:total_ROIs
    nexttile;
    oc_individualROI_subplot(data, showColorbar, colorMapType, colorLimits, lineWidth, ROI_index);
    title(sprintf("ROI %d", ROI_index), 'FontSize', 12);
end

% 添加全局colorbar（可选）
if showColorbar
    % 在最后加一个colorbar tile
    cb_ax = nexttile;
    colormap(cb_ax, feval(colorMapType, 256));
    caxis(cb_ax, colorLimits);
    colorbar(cb_ax, 'Location', 'eastoutside');
    axis off;
end

% 构建保存名称
colorLimits_note = ad_stringCombination(" - colorBar ", colorLimits);
lineWidth_note = ad_stringCombination(" - lineWidth ", lineWidth);
filename = "拼图_correlatio_ROImap" + colorLimits_note + lineWidth_note;
exportgraphics(gcf, filename + "." + format, 'Resolution', resolution);


% 保存数据处理记录
n = length(data.analyzedProcess) + 1;
step = sprintf("step%d", n);
processNote = "拼图_correlatio_ROImap" + colorLimits_note + lineWidth_note;

data = aa_addProcess(data, processDescription, processNote);
data = Aa_saveData(data);
