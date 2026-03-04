%% 代码简介 by Weiyi 2025/5/27
% 功能：对data.DFF进行降噪、量化spike的大小、数量等；
% 输入：data.DFF
% 输出：oasis.denoisedF/spike/spike_count


%% 运行执行功能的代码
source = data.DFF;

[row, col] = size (source);
denoisedF = zeros(row, col);
spike = zeros(row, col);
for i = progress(1 : row)
    y = source(i,:);
    
    % 此处运行OASIS，参数为默认参数，可以进行修改（但是目前我并不是非常清楚如何修改） Weiyi 2025/5/27
    % 【可修改传递的参数】
    [c, s, options] = deconvolveCa(y, 'foopsi', 'ar1','thresholded', 'smin', 0.5, 'optimize_pars', true, 'optimize_b', true);
    denoisedF(i,:) = c';
    spike(i,:)=s';
end
oasis.source = source;
oasis.denoisedF = denoisedF;
oasis.spike = spike;
data.oasis = oasis;

B_binaryzation_and_spike_counting;

processDescription = "Da_denoised_and_deconvolve";
processNote = "-";

%% 在data.analyzedProcess中存储代码运行历史
% 将该处理步骤写入analyzedProcess中
data = aa_addProcess(data, processDescription, processNote);
% 保存处理后的data文件
data = Aa_saveData(data);