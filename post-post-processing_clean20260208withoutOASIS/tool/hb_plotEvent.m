function data = hb_plotEvent(data, dataMatrix, index, frameDuration, line, figSize, ...
                              showXYTicks, showXYLabels, xyRatio, lineWidth, durationSet)
                          
    % durationSet为所选择的event定义方式，可以为event_mean或event_std
    % 绘制归一化钙信号trace图，支持显示选项与比例设置

    % 参数默认值处理
    if isempty(index), index = 1:size(dataMatrix, 1); end
    if isempty(frameDuration), frameDuration = [1 size(dataMatrix, 2)];
    else, frameDuration = max(1, frameDuration); end
    if isempty(line), line = []; end
    if nargin < 6 || isempty(figSize), figSize = [800 400]; end
    if nargin < 7 || isempty(showXYTicks), showXYTicks = true; end
    if nargin < 8 || isempty(showXYLabels), showXYLabels = true; end
    if nargin < 9 || isempty(xyRatio), xyRatio = [4 3]; end
    if nargin < 10 || isempty(lineWidth), lineWidth = 1; end

    % 时间轴（单位：秒）
    xAxis = (1/data.frameRate) : (1/data.frameRate) : (data.numFrames/data.frameRate);
    xRange = xAxis(frameDuration(1):frameDuration(2));
    
    % 归一化处理
    normalizedData = zeros(size(dataMatrix));
%    %【方式一】用最大值进行均一化
%     for i = 1:size(dataMatrix, 1)
%         maxVal = max(dataMatrix(i,:));
%         if maxVal > 0
%             normalizedData(i,:) = dataMatrix(i,:) / maxVal;
%         else
%             normalizedData(i,:) = dataMatrix(i,:);
%         end
%     end

%   【方式二】用统一的倍率进行等比放大
    for i = 1:size(dataMatrix, 1)
        maxVal = 200;
        normalizedData(i,:) = dataMatrix(i,:) / maxVal;
    end
    
    % 裁剪数据
    selectedData = normalizedData(index, frameDuration(1):frameDuration(2));
    selectedData_totalFrame = normalizedData(index, :);

    % 创建图像
    figure('Position', [400 300 figSize(1) figSize(2)]);
    hold on;
    n = size(selectedData,1);
    for i = 1:n
        plot(xRange , (selectedData(i,:) + i ),'k', 'LineWidth', lineWidth);
        durationSet_ROI = durationSet{1,index(i)};
        normData_ROI = selectedData_totalFrame(i,:);
        for j = 1:length(durationSet_ROI)
            event_frame = durationSet_ROI{1,j};
            hc_eventTrace(normData_ROI, event_frame, i, lineWidth, xAxis,frameDuration);            
        end
    end
    
    % 坐标轴控制
    if showXYTicks
        set(gca, 'XTickMode', 'auto', 'YTickMode', 'auto');
    else
        set(gca, 'XTick', [], 'YTick', []);
    end

    if showXYLabels
        xlabel('Time (s)');
        ylabel('Neuron index');
    else
        xlabel('');
        ylabel('');
    end

    % 标题与背景
%     title('Calcium signal trace');
    set(gca, 'YDir', 'normal');
    set(gca, 'color', 'none');
    pbaspect([xyRatio(1) xyRatio(2) 1]);

    % 添加红色虚线
    for i = 1:length(line)
        x = line(i) / data.frameRate;
        if x >= xRange(1) && x <= xRange(end)
            plot([x x], [0.5 size(selectedData, 1)+0.5], 'b--', 'LineWidth', 1.0);
        end
    end

    % 设置 y 轴范围
    ylim([0 size(selectedData,1)+1]);
    xStart = xRange(1);
    xEnd = xRange(end);
%     xlim([xRange(1) xRange(end)]);
    xlim([xStart xEnd]);
end

