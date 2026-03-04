% 依次读取excel中的地址，然后生成一个汇总的.mat文件
xlname ="H:\FLIT-B-ACC双光子\8#\20251224-术后 D7\1-浅层新视野\20251224-浅层新视野\export\Spontanous.xlsx";
folder = readcell(xlname);
folder = folder(~cellfun(@(x) isempty(x) || (isstring(x)&&strlength(x)==0), folder)); % 清理空行
dataCount = numel(folder);

dataCollected = {'mean_corr',...
                 'GCaMPevent.mean_all_Amp',...
                 'GCaMPevent.mean_all_duration_mean',...
                 'GCaMPevent.event_all_freq',...
                 'mean_AUC'};

dataSumName   = {'mean_corr','eventAmp','eventDuration','eventFreq','mean_AUC'};

% 用“字段结构体”来存（更符合你后面 dataSum.(sumName) 的写法）
dataSum = struct();
for n = 1:numel(dataCollected)
    dataSum.(dataSumName{n}) = nan(dataCount,1);  % 默认 NaN
end

for i = 1:dataCount
    file = fullfile(folder{i}, 'AnalyzedData.mat');

    if ~isfile(file)
        warning('File not found: %s', file);
        continue;
    end

    S = load(file);   % 不要直接 load 到工作区，避免污染
    if ~isfield(S,'data')
        warning('No variable "data" in file: %s', file);
        continue;
    end
    data = S.data;

    for j = 1:numel(dataCollected)   % <-- 【修正点】原来只跑一次
        paraName = dataCollected{j};
        sumName  = dataSumName{j};

        [val, ok] = getNestedFieldValue(data, paraName); % <-- 【修正点】支持 a.b.c
        if ok
            dataSum.(sumName)(i,1) = val;
        else
            warning('Missing field "%s" in file: %s', paraName, file);
            % 保持 NaN
        end
    end
end

% 如果你想保存汇总结果
save('dataSum_spontaneous.mat','dataSum');


%% ====== 辅助函数：支持 'a.b.c' 这种字段路径 ======
function [val, ok] = getNestedFieldValue(s, pathStr)
    ok = true;
    parts = strsplit(pathStr, '.');
    val = s;
    for k = 1:numel(parts)
        f = parts{k};
        if isstruct(val) && isfield(val, f)
            val = val.(f);
        else
            ok = false;
            val = [];
            return;
        end
    end
end
