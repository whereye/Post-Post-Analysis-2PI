function data = ha_plotTraces(data, dataMatrix, index, frameDuration, line, figSize, ...
                              showXYTicks, showXYLabels, xyRatio, lineWidth, index_picked)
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
    
%     【方式1】所有的数值都根据本神经元的最大值进行均一化
%     该方式可以较好地呈现神经元的自身放电情况
%     for i = 1:size(dataMatrix, 1)
%         maxVal = max(dataMatrix(i,:));
%         if maxVal > 0
%             normalizedData(i,:) = dataMatrix(i,:) / maxVal;
%         else
%             normalizedData(i,:) = dataMatrix(i,:) ;
%         end
%     end
    
    % 【方式2】如果神经元的最大dFF小于100，则以100为分母进行均一化处理
    % 该方式可以尽可能避免没有明显放电，只有基线的呈现时的嘈杂影响
%     for i = 1:size(dataMatrix, 1)
%         maxVal = max(dataMatrix(i,:));
%         if maxVal > 100
%             normalizedData(i,:) = dataMatrix(i,:) / maxVal;
%         else
%             normalizedData(i,:) = dataMatrix(i,:) / 100;
%         end
%     end
    
% %   【方式三】用统一的倍率进行等比放大
    for i = 1:size(dataMatrix, 1)
        maxVal = 200;
        normalizedData(i,:) = dataMatrix(i,:) / maxVal;
    end 


    
    % 裁剪数据
    selectedData = normalizedData(index, frameDuration(1):frameDuration(2));

    % 创建图像
    figure('Position', [400 300 figSize(1) figSize(2)]);
    hold on;
    
%     绘制每一个曲线
%     for i = 1:size(selectedData,1)
%         if i <= 2
%             plot(xRange , (selectedData(i,:) + i ), 'color',[0.75 0 0], 'LineWidth', lineWidth); 
%         elseif (2<i)&&(i <=4)
%             plot(xRange , (selectedData(i,:) + i ), 'color',[0.93 0.49 0.19], 'LineWidth', lineWidth); 
%         elseif (4<i)&&(i <=6)
%             plot(xRange , (selectedData(i,:) + i ), 'color',[0.44 0.68 0.28], 'LineWidth', lineWidth); 
%         elseif (6<i)&&(i <=8)
%             plot(xRange , (selectedData(i,:) + i ), 'color',[0.36 0.61 0.84], 'LineWidth', lineWidth); 
%         end
%     end
    
    k = 1;
    if isempty(index_picked) ==  1
        for i = 1:size(selectedData,1)
            plot(xRange , (selectedData(i,:) + i ), 'k', 'LineWidth', lineWidth);
        end
    elseif isempty(index_picked) == 0
        for i = 1:size(selectedData,1)
            if k <= length (index_picked)
                if i == index_picked(k)
                    plot(xRange , (selectedData(i,:) + i ), 'r', 'LineWidth', lineWidth);
                    k = k+1;
                else
                    plot(xRange , (selectedData(i,:) + i ), 'k', 'LineWidth', lineWidth);
                end
            else
                plot(xRange , (selectedData(i,:) + i ), 'k', 'LineWidth', lineWidth);
            end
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
            plot([x x], [0.5 size(selectedData, 1)+0.5], 'b--', 'LineWidth', 1.5);
        end
    end

    % 设置 y 轴范围
    ylim([0 size(selectedData,1)+1]);
    xStart = xRange(1);
    xEnd = xRange(end);
%     xlim([xRange(1) xRange(end)]);
    xlim([xStart xEnd]);
end

% 归一化处理
% 如果整个序列的荧光最大值没有超过100（即基本可观察到的放电）
% 使用100代替最大值进行均一化，防止过多展示基线
% Weiyi Ye @ Chen Lab, ZIDD 2025/6/17
% 好讨厌把自己辛辛苦苦写的代码给不会珍重这些代码的讨厌的人
% 烦死了