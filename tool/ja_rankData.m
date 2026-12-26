function data = ja_rankData(data, index)
    
    m = length(data.cellMasks);
    
    task1 = {'cellMasks'}; % 格式为 n×N 的参数，其中n为任意整数，N为ROI的数量；
    task2 = {'raw_F', 'neuropil_F', 'r_neuropil', 'DFF_raw', 'DFF', 'maskCoordinates'}; % 格式为 N×n 参数，其中n为任意证书，N为ROI的熟练；
    task3 = {'source', 'denoisedF', 'spike', 'denoisedF_binaryzation', 'spike_binaryzation', 'spike_count'}; % oasis相关参数
    
    if ~exist('data', 'var')
        error('变量data不存在于工作区，请检查数据是否加载。');
    end

    % 用于暂时存放处理后的数据
    processedData = data;

    % 对task中的各个参数进行清空，以便后续将调整过顺序的数据插入
    for i = 1:length(task1)
        paraName = task1{i};
        if isfield(data, paraName)
            [numRows, numCols] = size(data.(paraName));
            processedData.(paraName) = cell(numRows, numCols);
        end
    end

    for i = 1:length(task2)
        paraName = task2{i};
        if isfield(data, paraName)
            [numRows, numCols] = size(data.(paraName));
            processedData.(paraName) = zeros(numRows, numCols);
        end
    end

    for i = 1:length(task3)
        paraName = task3{i};
        if isfield(data.oasis, paraName)
            [numRows, numCols] = size(data.oasis.(paraName));
            processedData.oasis.(paraName) = zeros(numRows, numCols);
        end
    end

    for k = 1:m
        for j = 1:m
            if j == index(k)
                for task_no = 1:length(task1)
                    paraName = task1{task_no};
                    processedData.(paraName)(:,k) = data.(paraName)(:,j);
                end
                for task_no = 1:length(task2)
                    paraName = task2{task_no};
                    processedData.(paraName)(k,:) = data.(paraName)(j,:);
                end
                for task_no = 1:length(task3)
                    paraName = task3{task_no};
                    processedData.oasis.(paraName)(k,:) = data.oasis.(paraName)(j,:);
                end
            end
        end       
    end

    data = processedData;

end