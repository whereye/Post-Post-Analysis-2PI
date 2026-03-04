%% 写在最最最最最前面的亿些关于本系列代码的说明：
% 本系列代码是按照遗书的规格写的，即编者的期待是该代码可以独立于编者顺利地服务于任何无编程基础的同学
% 本系列代码（暂且命名为post-post代码）的第一版本，应该是截止至2025/5/27的版本，一共涉及以下功能：

%  —————————————【一般功能】—————————————
% 【D_denoised_and_deconvolve】调用OASIS，对数据进行降噪、spike统计等等
% 【E_filterData】对特定的ROI进行删除/保留（有三种模式）
% 【F_filterData_frameDuration】保留特定的时间序列区间段
% 【G_heatMap】绘制T×ROI的热力图
% 【H_plotDFF_traces】绘制T×ROI的线图
% 【I_aveProj_withROI】绘制average projection，以及所有圈选的ROI

%  ————————【针对特定刺激事件，如auto vonFrey】————————
% 【J_rankData】根据区间段内的信号强度对于ROI进行重新排序
% 【K_calculateAUC】计算特定区间段内的DFF曲线下面积（也可以计算z-score后的）

%  ————————【针对同步化放电的定量统计或可视化】————————
% 【L_calculateDistance】计算每个ROI之间的距离，用于后续观察距离和同步化程度之间的关系
% 【M_calculateCorrelation】计算相关性系数（即量化同步化的程度）
% 【N_correlation_heatMap】同步化热力图
% 【O_correlation_ROImap】一个比较fancy的图，会展示所有的ROI的坐标，并相互连线，线的颜色取决于同步化程度

% 可以观察到，上述代码的开头都是大写字母，因而命名为“大写字母系列”
% 哦对了，该系列代码命名为“post-post”，是因为其前序处理步骤为“Two-photon-calcium-post-processing”
% 也就是我们处理TIF使用的ABCD代码（当然，也有好多我修改过的不同版本，比如batch/big等等）
% 因为该系列代码是在post-processing的基础上进行处理，所以是post-post
% 或许后面会有post-post-post，但就算有，应该也不是我写了

% 既然有“大写字母系列”，就有“小写字母系列”
% 小写字母系列 对应的是一系列的函数function，主要是执行具体功能；
% 大写字母系列 对应主要功能是将参数传递到对应的function中，并执行前序处理和保存的工作；

% 所以一般不会修改小写字母系列的代码，因为大部分需要调整的参数都会在大写字母系列以变量的形式输入；
% 我已经尽可能把我能想到的常用的参数放在大写字母系列里了，剩下的应该不是很常用，或者难以以变量形式传递；
% 以上，Weiyi Ye @ Chenlab, ZIDD 2025/5/27

%% 代码简介 by Weiyi Ye 2025/5/27
% 本代码为大写字母系列唯一一个function，不进行运行，但是会贯彻所有大写字母代码；
% 本代码用于数据的保存

function data = Aa_saveData(data)

    % 请注意，后续代码中的【】内的变量为可以修改的内容，我会说明其含义，并注明格式并举例
    
    % 【filename】为保存经过上述处理的数据的文件名
    % [e.g.] filename = 'AnalyzedData.mat'
    % 则截止调用该代码之前的数据会被保存在当前文件夹的AnalyzedData.mat中
    filename = 'AnalyzedData.mat'; % 请输入'xxx.mat'，注意英文输入前后单引号
    
    save(filename, 'data');
end