function merge_twoPhoton_images(data, range_green, range_red, figSize)
% 功能：将 avg_projection（绿色）和 activity_map（红色）叠加绘制
% 输入：
%   data.avg_projection：512x512 single，平均投影图
%   data.activity_map：512x512 single，活动图
%   range_green：1x2 数组，绿色图像的颜色范围，例如 [0 0.5]
%   range_red：1x2 数组，红色图像的颜色范围，例如 [0 0.5]
%   figSize：1x2 数组，输出图像大小，例如 [1000 1000]

    % 读取数据
    greenImg = data.avg_projection;
    redImg = data.activity_map;

    % 归一化到 [0,1] 并根据输入范围裁剪
    greenNorm = greenImg / max(greenImg(:));
    greenNorm = greenNorm / range_green(2);
    greenNorm(greenNorm < range_green(1)) = range_green(1);
    
    redNorm = redImg / max(redImg(:));
    redNorm = redNorm / range_red(2);
    
    % 生成 RGB 图像
    rgbImage = zeros([size(greenImg), 3], 'single');
    rgbImage(:,:,1) = redNorm;   % 红色通道
    rgbImage(:,:,2) = greenNorm; % 绿色通道
    % 蓝色通道保持为0

    % 处理透明区域（数值为0的像素不着色 -> 保持黑色）
    rgbImage(repmat(greenImg==0 & redImg==0, [1,1,3])) = 0;

    % 绘制图像
    figure('Color','k','Position',[100 100 figSize(1) figSize(2)]);
    image(rgbImage);
    axis image;
    axis off; % 去掉坐标轴

end