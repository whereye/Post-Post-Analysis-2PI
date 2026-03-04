% 本代码的功能为对整个frame进行运算

% 初始化计算中的三个参数；
F0 = zeros(data.xPixels, data.yPixels);
dF = zeros(data.xPixels, data.yPixels);
% dFF = zeros(data.xPixels, data.yPixels);

% 输入需要进行运算的区间段
F0_duration = 400:450;
dF_duration = 500:520;

% 计算F0和dF的平均值
rawF = frameIntensity;
F0 = qb_averageIntensity(rawF, F0_duration,F0);
dF = qb_averageIntensity(rawF, dF_duration,dF);

% 对矩阵进行运算
dFF = (dF-F0)./F0 * 100;

% 对dFF进行平滑处理，用于得出最终的image
win = 7;                            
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

