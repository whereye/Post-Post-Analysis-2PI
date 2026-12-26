function filename = analysisFileName()
% Aa_saveData 和 AAA_BatchEvent 共用此处设置。保存本文件后再运行分析或汇总。
% 只修改下一行引号里的名称，不需要路径和 .mat 后缀。
    baseName = 'AnalyzedData';
    % baseName = 'AnalyzedData1';  % 实测示例。使用此行时请注释掉上方设置。
    % 同名保存会更新当前版本。保留旧版时，请在开始新分析前更改名称。
    baseName = strtrim(char(baseName));
    if isempty(baseName) || ~isrow(baseName) || any(ismember(baseName, '<>:"/\|?*'))
        error('请提供有效的分析文件名，不要包含路径。');
    end
    if endsWith(baseName, '.mat', 'IgnoreCase', true)
        baseName = baseName(1:end-4);
    end
    if isempty(strtrim(baseName))
        error('文件名不能为空。');
    end
    filename = [baseName '.mat'];
end
