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

    data.correlationIndex = correlationIndex;
    data.mean_corr = mean_corr;
end