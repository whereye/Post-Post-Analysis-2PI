function data = ma_calculateCorrlation(index, dataMatrix, frameDuration, data)
    
    if isempty(index)
        index = 1:size(dataMatrix, 1);
    end
    if isempty(frameDuration)
        frameDuration = [1 size(dataMatrix, 2)];
    else
        frameDuration = max(1, frameDuration);  % 确保不小于1
    end

    rawData = dataMatrix';    
    selectedData = rawData(frameDuration(1):frameDuration(2), index);
    
    num = size(selectedData,2);
    
    correlationIndex = zeros(size(selectedData,2), size(selectedData,2));             

    % 计算成对相关性矩阵
    for i = progress(1:num)
        for j = 1:size(selectedData,2)
            if i ~= j
                correlationIndex(i,j) = corr(selectedData(:,i), selectedData(:,j), 'Type', 'Spearman');
            else
                correlationIndex(i,j) = 1;
            end
        end
    end

    mask = ~eye(size(correlationIndex));
    values = correlationIndex(mask);
    mean_corr=nanmean(values);
    
    % 计算每个 neuron 与其他所有 neuron 的平均 correlation index
    correlationIndex_noSelf = correlationIndex;

    % 将对角线上的 1 去掉，避免自己和自己的相关性影响平均值
    correlationIndex_noSelf(eye(size(correlationIndex_noSelf)) == 1) = NaN;

    % 对每一行求平均，即每个 neuron 和其他 neuron 的平均相关性
    data.correlationIndex_cell = mean(correlationIndex_noSelf, 2, 'omitnan');

    data.correlationIndex = correlationIndex;
    data.mean_corr = mean_corr;
end