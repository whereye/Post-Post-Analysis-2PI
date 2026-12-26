function processedData = fa_filterData_pickedFrames(data, index)
    % 该代码用于保存特定的感兴趣的成像时间区间段（即选定的frames）    
    % 输入参数为：①原始数据集；②需要保留的数据的区间段；
    % 输出内容为仅保留感兴趣的区间段的数据集，不修改与固定参数，比如frame rate相关的参数信息；
    % Weiyi Ye @ Chenlab, ZIDD 2025/5/26
    
    %% 可能需要修改的部分，后续如果需要增加更多的不同类型的参数，需要加入具体的参数名称
    % 需要注意的是，本代码涉及到的参数都是具有时间信息的，比如DFF等；
    % ca代码是保留特定的ROI，而cb是保留特定的frame duration；
    % 因此，cb代码都是针对 ROI数量×total frames格式的double；
    
    task2 = {'raw_F', 'neuropil_F', 'r_neuropil', 'DFF_raw', 'DFF', 'maskCoordinates'}; % 格式为 N×n 参数，其中n为任意整数，N为ROI的数量；
    task3 = {'source', 'denoisedF', 'spike', 'denoisedF_binaryzation', 'spike_binaryzation', 'spike_count'}; % oasis相关参数
    
    %% 数据保留相关代码 ——Weiyi Ye @ Chenlab, ZIDD 2025/5/26
    % 改代码modified from ca；
    
    if ~exist('data', 'var')
        error('变量data不存在于工作区，请检查数据是否加载。');
    end
    
    % 用于暂时存放处理后的数据
    processedData = data;
    
    % 通过不同的前序处理步骤，最终得到需要进行保留的索引集index，并计算总数
    index_num = length(index);
        
    % 针对task2进行数据处理
    for i = 1:length(task2) % 遍历所有选中的task1
        paraName = task2{i}; % 当前task的参数名称
        k = 1; % 用于遍历所有需要保留的index的当前索引
        
        % 确认是否有选中的参数，如果有的话继续进行后续筛选及保存
        if isfield(data, paraName)
            [numRows, numCols] = size(data.(paraName));
            
            % 将所有数据暂存在processedData中，建立一个新的空变量，其大小为筛选掉
            processedData.(paraName) = zeros(numRows, index_num);
            
            % 遍历所有的原始数据，当当前的索引数j属于需要保留的索引时，将其写入暂存文件
            for j = 1:numCols
                if j == index(k)
                    processedData.(paraName)(:,k) = data.(paraName)(:,j);
                    if k < length(index)
                        k = k+1;
                    end
                end
            end
        end
    end
    for i = 1:length(task3) % 遍历所有选中的task1
        paraName = task3{i}; % 当前task的参数名称
        k = 1; % 用于遍历所有需要保留的index的当前索引
        
        % 确认是否有选中的参数，如果有的话继续进行后续筛选及保存
        if isfield(data.oasis, paraName)
            [numRows, numCols] = size(data.oasis.(paraName));
            
            % 将所有数据暂存在processedData中，建立一个新的空变量，其大小为筛选掉
            processedData.oasis.(paraName) = zeros(numRows, index_num);
            
            % 遍历所有的原始数据，当当前的索引数j属于需要保留的索引时，将其写入暂存文件
            for j = 1:numCols
                if j == index(k)
                    processedData.oasis.(paraName)(:,k) = data.oasis.(paraName)(:,j);
                    if k < length(index)
                        k = k+1;
                    end
                end
            end
        end
    end
end