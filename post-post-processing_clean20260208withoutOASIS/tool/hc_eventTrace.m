

% 此处的normalizedData与hb的normalizedData不完全一致，此处指的是单独一个神经元的数据；
function hc_eventTrace(normData_ROI, event_frame,i,lineWidth,xAxis, frameDuration)

    duration_start = event_frame (1,1);
    duration_end = event_frame(1, end);

%     if (duration_start > frameDuration(1)) && (duration_end< frameDuration(2))
%         xRange = xAxis(duration_start: duration_end);
%         pickedData = normData_ROI(:, duration_start:duration_end);
% 
%         plot(xRange, pickedData+i,'r','lineWidth',lineWidth);
%     end
    xRange = xAxis(duration_start: duration_end);
    pickedData = normData_ROI(:, duration_start:duration_end);

    plot(xRange, pickedData+i,'r','lineWidth',lineWidth);

end