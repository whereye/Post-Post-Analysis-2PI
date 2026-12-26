% clear index_delete;
%% 默认分析流程
% 开始前在 analysisFileName.m 确认版本名。同名文件会被更新。
% 如需刺激响应和分窗 AUC，分别设置 Ra 与 Kc 中的刺激帧及窗口。未设置时跳过。
% 若汇总需要 data.mean_AUC，另行运行 Kb_calculateAUC_wholeTrace。
Ba_copyData;
Ca_maskCoordinates;
Da_denoised_and_deconvolve;
Ga_heatMap_raw;
Ha_plotDFF_traces;
Pa_extractGCaMPevents;
Ia_aveProj_withROI;
Ra_EvokedNeuronAnalysis;
Kc_calculateAUC_batch;
%% 【方案1】全流程基于event自动化处理
% Ba_copyData;
% Ca_maskCoordinates;
% Da_denoised_and_deconvolve;
% Ha_plotDFF_traces;
% Pa_extractGCaMPevents;
% Ed_filterData_autoByEvent;
% Ha_plotDFF_traces;
% Ga_heatMap_raw;
% Pa_extractGCaMPevents;
% Ia_aveProj_withROI;
% La_calculateDistance;
% Ma_calculateCorrelation;
% Nb_sortedCorrelation_heatMap;
% Oa_correlation_ROImap;
% Kc_calculateAUC_batch;
% Kb_calculateAUC_wholeTrace;

%% 【方案2】完成方案1运行后，需要使用Fb删除z轴波动的信号。填写完Fb后运行下述程序
% Fb_filterData_frameDeletion;
% Ha_plotDFF_traces;
% Pa_extractGCaMPevents;
% Ga_heatMap_raw;
% Ia_aveProj_withROI;
% La_calculateDistance;
% Ma_calculateCorrelation;
% Nb_sortedCorrelation_heatMap;
% Oa_correlation_ROImap;
% Kc_calculateAUC_batch;

%% 【方案3】如果需要运行Ea删除特定的ROI，填写完Ea后，运行下述程序
% Ea_filterData_delete; % 切记前往Ea修改需要更改的具体ROI
% Ha_plotDFF_traces;
% Ga_heatMap_raw;
% Pa_extractGCaMPevents;
% Ia_aveProj_withROI;
% La_calculateDistance;
% Ma_calculateCorrelation;
% Nb_sortedCorrelation_heatMap;
% Oa_correlation_ROImap;

clear index_delete;