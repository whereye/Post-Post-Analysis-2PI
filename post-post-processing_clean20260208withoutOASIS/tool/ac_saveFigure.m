function ac_saveFigure(filename, format, resolution)
% 保存当前图像到指定格式的文件中
% filename: 保存的文件名（不带后缀，如 'Figure1'）
% format: 图片格式，如 'png', 'tif', 'svg', 'pdf'
% resolution: 分辨率（单位 dpi），如 300

    % 设置默认值
    if nargin < 2 || isempty(format)
        format = 'png';
    end
    if nargin < 3 || isempty(resolution)
        resolution = 300;
    end

    % 检查格式是否合法
    validFormats = {'png', 'tif', 'tiff', 'jpg', 'jpeg', 'pdf', 'eps', 'svg'};
    if ~ismember(lower(format), validFormats)
        error('Unsupported file format: %s', format);
    end

    % 拼接完整文件名
    fullFilename = sprintf('%s.%s', filename, format);

    % 尝试保存当前图像
    try
        exportgraphics(gcf, fullFilename, 'Resolution', resolution);
        fprintf('Figure saved as %s (Resolution: %ddpi)\n', fullFilename, resolution);
    catch ME
        warning('Failed to save figure: %s\n', ME.message);
    end
end
