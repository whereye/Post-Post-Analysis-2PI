% Excel 每个非空单元格填写一个数据文件夹路径。汇总只读取选定版本，不回退到旧文件。
% xlname = 'folders.xlsx';  % 路径示例
xlname = '';  % 留空时弹窗选择 Excel
if isempty(xlname)
    [listName, listDir] = uigetfile({'*.xlsx;*.xls','Excel 文件'}, '选择文件夹清单');
    if isequal(listName, 0)
        return
    end
    xlname = fullfile(listDir, listName);
end
analysisName = analysisFileName();  % 与 Aa_saveData 共用
savedName = 'dataSum';  % 汇总结果单独命名，不影响分析版本
if strcmpi(savedName, analysisName) || strcmpi([savedName '.mat'], analysisName)
    error('汇总文件与分析文件不能同名，请修改 savedName。');
end
fprintf('批量汇总读取 %s\n', analysisName);
folder = readcell(xlname);
folder = folder(cellfun(@(x) ischar(x) || (isstring(x) && isscalar(x)), folder));
folder = strtrim(string(folder(:)));
folder = folder(~ismissing(folder) & strlength(folder) > 0);
dataCount = numel(folder);
if dataCount == 0
    error('Excel 中没有有效的文件夹路径。');
end
loadedCount = 0;

% mean_AUC 来自 Kb 全程分析。Kc 的分窗结果位于 data.AUC，不等同于此字段。
dataCollected = {'GCaMPevent.mean_all_Amp',...
                 'GCaMPevent.mean_all_duration_mean',...
                 'GCaMPevent.event_all_freq',...
                 'mean_AUC'};

dataSumName   = {'eventAmp','eventDuration','eventFreq','mean_AUC'};

% 按字段存储每个文件夹的统计值。
dataSum = struct();
for n = 1:numel(dataCollected)
    dataSum.(dataSumName{n}) = nan(dataCount,1);  % 默认 NaN
end

for i = 1:dataCount
    file = fullfile(folder(i), analysisName);

    if ~isfile(file)
        warning('File not found: %s', file);
        continue;
    end

    S = load(file, 'data');  % 不替换工作区正在分析的 data
    if ~isfield(S,'data')
        warning('No variable "data" in file: %s', file);
        continue;
    end
    loadedCount = loadedCount + 1;

    for j = 1:numel(dataCollected)   % <-- 【修正点】原来只跑一次
        paraName = dataCollected{j};
        sumName  = dataSumName{j};

        [val, ok] = getNestedFieldValue(S.data, paraName); % <-- 【修正点】支持 a.b.c
        if ok
            dataSum.(sumName)(i,1) = val;
        else
            warning('Missing field "%s" in file: %s', paraName, file);
            % 保持 NaN
        end
    end
end

if loadedCount == 0
    warning('没有成功读取 %s，保留已有的汇总文件。', analysisName);
    return
end
% 如果你想保存汇总结果
save(savedName,'dataSum');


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
