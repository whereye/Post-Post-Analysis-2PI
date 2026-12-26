%% 代码简介 by Weiyi 2025/5/27
% 功能：对data.DFF进行降噪、量化spike的大小、数量等；
% 输入：data.DFF
% 输出：oasis.denoisedF/spike/spike_count


%% 运行执行功能的代码
source = data.DFF;
% smin = 0.5;  % 实测示例
smin = [];  % 留空沿用原流程的 OASIS 参数
if isempty(smin), smin = 0.5; end

[row, col] = size (source);
denoisedF = zeros(row, col);
spike = zeros(row, col);
for i = progress(1 : row)
    y = source(i,:);
    
    % OASIS 参数见下方 deconvolveCa 调用。
    % 【可修改传递的参数】
    [c, s, options] = deconvolveCa(y, 'foopsi', 'ar1','thresholded', 'smin', smin, 'optimize_pars', true, 'optimize_b', true);
    denoisedF(i,:) = c';
    spike(i,:)=s';
end
oasis.source = source;
oasis.denoisedF = denoisedF;
oasis.spike = spike;
% 保留原流程的二值化与计数规则。下方通过 Aa_saveData 统一保存当前版本。
oasis.denoisedF_binaryzation = double(denoisedF > 0.1);
oasis.spike_binaryzation = double(spike ~= 0);
oasis.spike_count = sum(oasis.spike_binaryzation, 2);
data.oasis = oasis;

processDescription = "Da_denoised_and_deconvolve";
processNote = "-";

%% 在data.analyzedProcess中存储代码运行历史
% 将该处理步骤写入analyzedProcess中
data = aa_addProcess(data, processDescription, processNote);
% 保存处理后的data文件
data = Aa_saveData(data);