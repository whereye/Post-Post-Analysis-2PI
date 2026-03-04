function [freqs, amps, fwhms] = p_analyzedCaTraces(dFF, Fs)
% 输入参数：
%   dFF: Ncells × T 的钙信号矩阵，每一行是一个细胞的 ΔF/F 序列
%   Fs:  采样率（Hz）
%
% 输出参数：
%   freqs: 每个细胞的钙事件频率 (Hz)
%   amps:  每个细胞的平均事件振幅
%   fwhms: 每个细胞的平均半高宽（秒）

% 初始化输出
[nCells, ~] = size(dFF);
freqs = zeros(nCells, 1);
amps  = zeros(nCells, 1);
fwhms = zeros(nCells, 1);




for i = 1:nCells
    
    quiet_window = dFF(i:round(10 * Fs));  % 前10秒视为静息段
    sigma = std(quiet_window);             % 估计静息噪声

    prom_thresh = 3 * sigma;

    trace = dFF(i, :);

    % 去噪（可选）：平滑
    trace_smooth = smoothdata(trace, 'movmean', round(0.5*Fs));  % 0.5秒滑窗

    % 找峰值
    [pks, locs, widths, proms] = findpeaks(trace_smooth, ...
        'MinPeakProminence', prom_thresh, ...       % 设置峰值显著性阈值
        'MinPeakDistance', round(0.5*Fs));  % 避免过于密集检测
    
    % 频率
    duration = length(trace) / Fs;  % 秒
    freqs(i) = length(locs) / duration;  % Hz

    % 振幅
    amps(i) = mean(pks);

    % 半高宽（单位：帧）
    fwhms_frames = widths;  % findpeaks返回的widths为半高宽（帧）
    fwhms(i) = mean(fwhms_frames) / Fs;  % 转换为秒
end

% 输出部分统计信息
fprintf('---- Summary ----\n');
fprintf('Mean frequency: %.2f Hz\n', nanmean(freqs));
fprintf('Mean amplitude: %.3f\n', nanmean(amps));
fprintf('Mean FWHM: %.3f s\n', nanmean(fwhms));

end
