function data = ka_calculateAUC(data, dataMatrix, frameDuration)
    % --- 提取帧段信息 ---
    startFrame = frameDuration(1);
    endFrame = frameDuration(2);

    % --- 构建字段名 ---
    frameFieldName = sprintf('frame_%d_%d', startFrame, endFrame);
    mean_frameFieldName = sprintf('mean_frame_%d_%d', startFrame, endFrame);
    aucFieldName = sprintf('AUC_%d_%d', startFrame, endFrame);
    mean_aucFieldName = sprintf('mean_AUC_%d_%d', startFrame, endFrame);
    
    % --- 提取区间段数据 ---
    data.pickedDuration.(frameFieldName) = dataMatrix(:, startFrame:endFrame);
    data.pickedDuration.(mean_frameFieldName) = mean(dataMatrix(:, startFrame:endFrame));
    
    % --- 构造时间轴（单位为秒） ---
    frameRate = data.frameRate;
    timeVector = (startFrame:endFrame) / frameRate; % size: 1 × N_segment

    % --- 计算AUC ---
    nROI = size(dataMatrix, 1);
    aucValues = zeros(nROI, 1);

    for i = 1:nROI
        y = dataMatrix(i, startFrame:endFrame);     % 当前ROI的数据
        aucValues(i) = trapz(timeVector, y);        % 使用trapz进行积分
    end
    mean_aucValues = mean(aucValues);
    % --- 保存AUC结果 ---
    data.AUC.(aucFieldName) = aucValues;
    data.AUC.(mean_aucFieldName) = mean_aucValues;
end
