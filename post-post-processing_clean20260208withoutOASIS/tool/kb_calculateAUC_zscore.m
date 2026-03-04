function data = kb_calculateAUC_zscore(data, dataMatrix, frameDuration)
    % 提取帧段信息
    startFrame = frameDuration(1);
    endFrame = frameDuration(2);

    % 构建字段名
    frameFieldName = sprintf('frame_%d_%d', startFrame, endFrame);
    zscoreFieldName = sprintf('zscore_%d_%d', startFrame, endFrame);
    mean_zscoreFieldName = sprintf('mean_zscore_%d_%d', startFrame, endFrame);
    aucFieldName = sprintf('AUC_zscore_%d_%d', startFrame, endFrame);
    mean_aucFieldName = sprintf('mean_AUC_zscore_%d_%d', startFrame, endFrame);

    % 提取片段数据
    pickedData = dataMatrix(:, startFrame:endFrame);
    data.pickedDuration.(frameFieldName) = pickedData;

    % z-score 使用全程 mean/std 来标准化片段
    fullMean = mean(dataMatrix, 2);         % n×1，每个ROI全程平均值
    fullStd  = std(dataMatrix, 0, 2);       % n×1，每个ROI全程标准差
    fullStd(fullStd == 0) = 1;              % 防止除以0

    % z-score 标准化
    pickedData_z = (pickedData - fullMean) ./ fullStd;
    mean_pickedData_z = mean(pickedData_z);
    % 保存 z-score 后的片段数据
    data.pickedZscore.(zscoreFieldName) = pickedData_z;
    data.pickedZscore.(mean_zscoreFieldName) = mean_pickedData_z;

    % 构造时间轴（单位：秒）
    frameRate = data.frameRate;
    timeVector = (startFrame:endFrame) / frameRate;

    % 计算每个 ROI 的 AUC
    nROI = size(dataMatrix, 1);
    aucValues = zeros(nROI, 1);
    for i = 1:nROI
        y = pickedData_z(i, :);
        aucValues(i) = trapz(timeVector, y);
    end
    mean_aucValues = mean(aucValues);
    % 保存 AUC 结果
    data.AUC.(aucFieldName) = aucValues;
    data.AUC.(mean_aucFieldName) = mean_aucValues;
end
