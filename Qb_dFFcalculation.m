% 本代码的功能为对整个frame进行运算


% 输入需要进行运算的区间段
% F0_duration = 400:450;  % 实测示例
F0_duration = [];  % 基线的帧编号，例如 400:450
% dF_duration = 500:520;  % 实测示例
dF_duration = [];  % 响应的帧编号，例如 500:520
if isempty(F0_duration) || isempty(dF_duration)
    disp('跳过 Qb，请先填写基线和响应帧范围。');
    return
end
validateattributes(F0_duration, {'numeric'}, {'row','integer','positive','<=',numel(frameIntensity)});
validateattributes(dF_duration, {'numeric'}, {'row','integer','positive','<=',numel(frameIntensity)});

% 初始化计算中的三个参数；
F0 = zeros(data.xPixels, data.yPixels);
dF = zeros(data.xPixels, data.yPixels);
% dFF = zeros(data.xPixels, data.yPixels);
% 计算F0和dF的平均值
rawF = frameIntensity;
F0 = qb_averageIntensity(rawF, F0_duration,F0);
dF = qb_averageIntensity(rawF, dF_duration,dF);

% 对矩阵进行运算
dFF = (dF-F0)./F0 * 100;

% 对dFF进行平滑处理，用于得出最终的image
% win = 7;  % 实测示例
win = [];  % 平滑窗口边长，留空时沿用 7 × 7
if isempty(win), win = 7; end
smoothedDFF = qc_smooth_df_image(dFF, win);

data.F0 = F0;
data.dF = dF;
data.dFF = dFF;
data.smoothedDFF = smoothedDFF;

% 保存对应的参数
F0_name = qd_fileNameCombination(F0_duration, "F0 ");
dF_name = qd_fileNameCombination(dF_duration, "dF ");

save_name = F0_name+dF_name+".mat";
save(save_name, 'data');

