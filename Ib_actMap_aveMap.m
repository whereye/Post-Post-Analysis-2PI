
% colorRange_ave = [0 0.5];  % 旧版示例，当前 RGB 叠图由下方的增益控制
% colorRange_act = [0 0.5];
% aveGain = 5; actGain = 2;  % 实测示例
aveGain = [];  % 留空沿用原有显示增益
actGain = [];
if isempty(aveGain), aveGain = 5; end
if isempty(actGain), actGain = 2; end
xyRatio = [1 1];
figSize = [1000 1000];
showXYTicks = false;
showColorbar = false;


% 步骤1：归一化图像
ave_proj = data.avg_projection;
activityMap = data.activity_map;

norAveProjection = ave_proj / max(ave_proj(:))*aveGain; % 可以调整Ave projection的强度
norActMap = activityMap / max(activityMap(:))*actGain; % 可以调整Activity map的强度

% 步骤2：RGB colormap（绿色和红色）
cmap_green = [linspace(0,0,256)', linspace(0,1,256)', linspace(0,0,256)']; % 黑->绿
cmap_red   = [linspace(0,1,256)', linspace(0,0,256)', linspace(0,0,256)']; % 黑->红

% 步骤3：映射为RGB图像
greenImg = ind2rgb(gray2ind(norAveProjection, 256), cmap_green);  % 底图，绿色
redImg   = ind2rgb(gray2ind(norActMap, 256), cmap_red);            % 热点图，红色

% 步骤4：绘图
figure('Position', [500, 300, figSize(1), figSize(2)]);
imshow(greenImg);
hold on;

% 叠加红色热点图，带透明度
h2 = imshow(redImg);
set(h2, 'AlphaData', 0.5);  % 半透明覆盖

% 设置比例等参数
axis image;
daspect([xyRatio(1), xyRatio(2), 1]);

if ~showXYTicks
    set(gca, 'XColor', 'none', 'YColor', 'none');
end
if showColorbar
    colorbar;
end
