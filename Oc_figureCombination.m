%% 输入参数
showColorbar = false;
colorMapType = 'turbo';  % 可选 colormap 类型
% colorLimits = [0, 0.5];  % 实测示例
colorLimits = [];  % [] 采用绘图函数默认值 [0 1]
lineWidth = 1;

format = 'png';          % 保存图片格式
resolution = 300;

% a = 4;  % 实测示例
a = [];  % 行数，留空自动计算
% b = 11;  % 实测示例
b = [];  % 列数，留空自动计算
% total_ROIs = 44;  % 实测示例
total_ROIs = [];  % 留空绘制全部 ROI
if isempty(total_ROIs)
    total_ROIs = size(data.correlationIndex, 1);
end
validateattributes(total_ROIs, {'numeric'}, {'scalar','integer','positive','<=',size(data.correlationIndex,1)});
tileCount = total_ROIs + double(showColorbar);
if isempty(a) && isempty(b)
    b = ceil(sqrt(tileCount));
end
if isempty(a), a = ceil(tileCount/b); end
if isempty(b), b = ceil(tileCount/a); end
if a*b < tileCount
    error('请增加拼图行列数，或留空自动计算。');
end
if isempty(colorLimits), colorLimits = [0 1]; end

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
processDescription = "Oc_figureCombination";
n = length(data.analyzedProcess) + 1;
step = sprintf("step%d", n);
processNote = "拼图_correlatio_ROImap" + colorLimits_note + lineWidth_note;

data = aa_addProcess(data, processDescription, processNote);
data = Aa_saveData(data);
