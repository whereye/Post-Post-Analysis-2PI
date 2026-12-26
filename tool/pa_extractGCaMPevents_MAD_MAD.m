function GCaMPevent = pa_extractGCaMPevents_MAD_MAD(data, c, dataMatrix, minFrames, maxFrames)
    % 输入：
    % - data：结构体，包含 frameRate
    % - c：用于计算threshold的倍数因子
    % - dataMatrix：n × N，每行一个ROI，每列一个frame

    [n, N] = size(dataMatrix);
%     frameRate = data.frameRate;
%     minFrames = ceil(minFrame * frameRate);  % event最短持续帧数

    % 初始化结构体
%     GCaMPevent.DFF_mean = mean(dataMatrix, 2);
    GCaMPevent.DFF_median = median(dataMatrix, 2);

    % =======================  [MOD #1]  =======================
    % 原来：GCaMPevent.DFF_std = std(dataMatrix, 0, 2);
    % 改为：用每个 ROI 的 MAD 估计噪声强度（robust sigma）
    % 说明：mad(x,1,dim) = median(|x-median(x)|) along dim
    %      对高斯噪声：MAD ≈ 0.6745*std，所以除以 0.6745 得到等价 sigma
    GCaMPevent.DFF_mad = mad(dataMatrix, 1, 2) / 0.6745;   % [MOD]
    % ==========================================================
    % 阈值的基线与离散度分别由下方公式指定。
% 	GCaMPevent.threshold =  GCaMPevent.DFF_mean + c * GCaMPevent.DFF_mad;
    GCaMPevent.threshold = GCaMPevent.DFF_median + c * GCaMPevent.DFF_mad;  % 2026/1/4 weiyi 将均值修改为中位数
    GCaMPevent.eventFrame = cell(1, n);
    GCaMPevent.eventAmp = cell(1, n);
    GCaMPevent.event_std = cell(1, n);
    GCaMPevent.event_mean = cell(1, n);

    % 遍历每个 ROI
    for i = 1:n
        trace = dataMatrix(i, :);
        thr = GCaMPevent.threshold(i);
        medianVal = GCaMPevent.DFF_median(i);

        % 标记所有大于阈值的点
        aboveThr = trace > thr;

        % 寻找event_std片段
        d = diff([0, aboveThr, 0]);
        starts = find(d == 1);
        ends = find(d == -1) - 1;

        validEvents = {};
        peaks = [];
        peakFrames = [];
        medianEvents = {};

        for j = 1:length(starts)
            segStart = starts(j);
            segEnd = ends(j);
            if (segEnd - segStart + 1) >= minFrames && (segEnd - segStart + 1)<= maxFrames
                eventFrames = segStart:segEnd;
                validEvents{end+1} = eventFrames;  % event_std

                % 找eventFrame 和 eventAmp
                [amp, idx] = max(trace(eventFrames));
                peakFrames(end+1) = eventFrames(idx);  % 相对frame
                peaks(end+1) = amp;

                % 找event_mean: 以 mean 为下界，向两边扩展
                left = peakFrames(end);
                while left > 1 && trace(left) > medianVal
                    left = left - 1;
                end
                right = peakFrames(end);
                while right < N && trace(right) > medianVal
                    right = right + 1;
                end
                medianEvents{end+1} = left:right;
            end
        end

        % 存入结构体
        GCaMPevent.event_std{i} = validEvents;
        GCaMPevent.eventFrame{i} = peakFrames;
        GCaMPevent.eventAmp{i} = peaks;
        GCaMPevent.event_mean{i} = medianEvents;
    end
end
