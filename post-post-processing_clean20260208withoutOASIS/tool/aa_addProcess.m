function data = aa_addProcess(data, processDescription, processNote)
% ma_addProcess 添加一个分析步骤记录到 data.analyzedProcess 中
%
% 输入参数：
%   data               - 包含 analyzedProcess 字段的结构体
%   processDescription - 描述处理步骤的字符串
%
% 输出参数：
%   data - 添加了新的步骤记录后的结构体

    % 如果字段不存在或为空，则初始化
    if ~isfield(data, 'analyzedProcess') || isempty(data.analyzedProcess)
        data.analyzedProcess = struct('ID', {}, 'Description', {}, 'Note', {});
    end

    % 获取当前处理步骤数量，确定新的 ID
    n = length(data.analyzedProcess) + 1;

    % 创建新的条目
    newEntry.ID = n;
    newEntry.Description = processDescription;
    newEntry.Note = processNote;

    % 添加到结构体数组中
    data.analyzedProcess(end+1) = newEntry;

    % 控制台输出提示
    fprintf('[✓] Step %d added: %s\n', n, processDescription);
end
