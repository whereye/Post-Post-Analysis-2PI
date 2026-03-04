function data = pb_analyzeEvent(data)
    % 提取输入
    frameRate = data.frameRate;
    GCaMPevent = data.GCaMPevent;
    DFF = data.DFF;

    [nROI, totalFrame] = size(DFF);
    totalTime = totalFrame / frameRate;

    % 初始化结构
    GCaMPevent.event_duration_std = cell(1, nROI);
    GCaMPevent.event_duration_mean = cell(1, nROI);

    GCaMPevent.mean_ROI_Amp = nan(nROI, 1);
    GCaMPevent.mean_ROI_duration_std = nan(nROI, 1);
    GCaMPevent.mean_ROI_duration_mean = nan(nROI, 1);
    GCaMPevent.event_ROI_freq = nan(nROI, 1);

    % 遍历每一个 ROI 进行计算
    for i = 1:nROI
        ampList = GCaMPevent.eventAmp{i};
        stdFrameList = GCaMPevent.event_std{i};
        meanFrameList = GCaMPevent.event_mean{i};

        % 初始化 event duration 列表
        dur_std = zeros(1, length(stdFrameList));
        for j = 1:length(stdFrameList)
            frames = stdFrameList{j};
            dur_std(j) = (frames(end) - frames(1) + 1) / frameRate;
        end
        GCaMPevent.event_duration_std{i} = dur_std;

        dur_mean = zeros(1, length(meanFrameList));
        for j = 1:length(meanFrameList)
            frames = meanFrameList{j};
            dur_mean(j) = (frames(end) - frames(1) + 1) / frameRate;
        end
        GCaMPevent.event_duration_mean{i} = dur_mean;

        % 计算平均值：幅度、持续时间、频率
        if ~isempty(ampList)
            GCaMPevent.mean_ROI_Amp(i) = mean(ampList, 'omitnan');
            GCaMPevent.mean_ROI_duration_std(i) = mean(dur_std, 'omitnan');
            GCaMPevent.mean_ROI_duration_mean(i) = mean(dur_mean, 'omitnan');
            GCaMPevent.event_ROI_freq(i) = length(ampList) / totalTime;
        end
    end

    % 所有 ROI 平均值
    GCaMPevent.mean_all_Amp = mean(GCaMPevent.mean_ROI_Amp, 'omitnan');
    GCaMPevent.mean_all_duration_std = mean(GCaMPevent.mean_ROI_duration_std, 'omitnan');
    GCaMPevent.mean_all_duration_mean = mean(GCaMPevent.mean_ROI_duration_mean, 'omitnan');
    GCaMPevent.event_all_freq = mean(GCaMPevent.event_ROI_freq, 'omitnan');

    % 将结果写入 data
    data.GCaMPevent = GCaMPevent;
end
