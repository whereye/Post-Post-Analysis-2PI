function mc_correlationLineChart(data)

    % 设置三种 bin 类型与对应字段名
    binTypes = {'corrPer25', 'corrPer50', 'corrPer100'};
    binWidths = [25, 50, 100];

    for i = 1:length(binTypes)
        fieldName = binTypes{i};
        binWidth = binWidths(i);

        % 检查字段是否存在
        if ~isfield(data, fieldName)
            warning('字段 %s 不存在，跳过该图绘制。', fieldName);
            continue;
        end

        % 取出矩阵
        mat = data.(fieldName);  % m x n
        % 计算均值与SEM
        meanVals = nanmean(mat, 1);  % 1 x n
        semVals = nanstd(mat, 0, 1) ./ sqrt(sum(~isnan(mat), 1));  % 1 x n

        % 构造 x 轴
        x = (0:size(mat,2)-1) * binWidth + binWidth/2;

        % 绘图
        figure('Color', 'w');
        hold on;
        errorbar(x, meanVals, semVals, 'o-', 'LineWidth', 1.5, 'MarkerSize', 6);
        xlabel('Distance (pixels)');
        ylabel('Correlation');
        title(sprintf('Correlation vs Distance (%d-pixel bin)', binWidth));
        grid on;
        box on;

        % 保存图片
        fileName = sprintf('correlation_line_%dpx.png', binWidth);
        saveas(gcf, fileName);
        close(gcf);  % 关闭当前图
    end

    disp('✅ 所有图像绘制与保存完毕。');
end
