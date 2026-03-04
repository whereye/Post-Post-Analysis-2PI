function processedData = ea_filterData(data, index)
    % 该代码用于保留特定感兴趣的ROI，输入参数为：①原始数据集；②需要保留的数据的索引；
    % 输出内容为仅保留感兴趣的ROI后的数据集，不修改与固定参数，比如frame rate相关的参数信息；
    % Weiyi Ye @ Chenlab, ZIDD 2025/5/20
    
    %% 可能需要修改的部分，后续如果需要增加更多的不同类型的参数，需要加入具体的参数名称
    % 需要注意，根据参数的具体格式，放入不同的task集中
    % 如果报错的话，可能是新增的数据类型与旧的数据类型冲突（如旧的是cell e.g. 'cellMasks'，而新增的数据是double）
    % 后续增添的时候，一方面注意数据的大小是n×N还是N×n；
    % 还需要注意数据的数据类型是double/single或者cell，做一些有智慧的debug；
    
    task1 = {'cellMasks'}; % 格式为 n×N 的参数，其中n为任意整数，N为ROI的数量；
    task2 = {'raw_F', 'neuropil_F', 'r_neuropil', 'DFF_raw', 'DFF', 'maskCoordinates'}; % 格式为 N×n 参数，其中n为任意整数，N为ROI的数量；
    task3 = {'source', 'denoisedF', 'spike', 'denoisedF_binaryzation', 'spike_binaryzation', 'spike_count'}; % oasis相关参数
    %% 数据保留相关代码 ——Weiyi Ye @ Chenlab, ZIDD 2025/5/20
    
    if ~exist('data', 'var')
        error('变量data不存在于工作区，请检查数据是否加载。');
    end
    
    % 用于暂时存放处理后的数据
    processedData = data;
    
    % 通过不同的前序处理步骤，最终得到需要进行保留的索引集index，并计算总数
    index_num = length(index);
    
    % 针对task1进行数据处理
    for i = 1:length(task1) % 遍历所有选中的task1
        paraName = task1{i}; % 当前task的参数名称
        k = 1; % 用于遍历所有需要保留的index的当前索引
        
        % 确认是否有选中的参数，如果有的话继续进行后续筛选及保存
        if isfield(data, paraName)
            [numRows, numCols] = size(data.(paraName));
            
            % 将所有数据暂存在processedData中，建立一个新的空变量，其大小为筛选掉
            processedData.(paraName) = cell(numRows, index_num);
            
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

    % 针对task2进行数据处理
    for i = 1:length(task2) % 遍历所有选中的task1
        paraName = task2{i}; % 当前task的参数名称
        k = 1; % 用于遍历所有需要保留的index的当前索引
        
        % 确认是否有选中的参数，如果有的话继续进行后续筛选及保存
        if isfield(data, paraName)
            [numRows, numCols] = size(data.(paraName));
            
            % 将所有数据暂存在processedData中，建立一个新的空变量，其大小为筛选掉
            processedData.(paraName) = zeros(index_num, numCols);
            
            % 遍历所有的原始数据，当当前的索引数j属于需要保留的索引时，将其写入暂存文件
            for j = 1:numRows
                if j == index(k)
                    processedData.(paraName)(k,:) = data.(paraName)(j,:);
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
            processedData.oasis.(paraName) = zeros(index_num, numCols);
            
            % 遍历所有的原始数据，当当前的索引数j属于需要保留的索引时，将其写入暂存文件
            for j = 1:numRows
                if j == index(k)
                    processedData.oasis.(paraName)(k,:) = data.oasis.(paraName)(j,:);
                    if k < length(index)
                        k = k+1;
                    end
                end
            end
        end
    end

end