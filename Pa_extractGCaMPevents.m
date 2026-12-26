
dataMatrix = data.DFF;
% dataMatrix = data.oasis.denoisedF;
c =2;
minFrames = 3;
maxFrames = 70;
% data.GCaMPevent = pa_extractGCaMPevents(data, c, dataMatrix, minFrames);
data.GCaMPevent = pa_extractGCaMPevents_MAD_MAD(data, c, dataMatrix, minFrames, maxFrames);
% data.GCaMPevent = pa_extractGCaMPevents_Mean_MAD(data, c, dataMatrix, minFrames);
data = pb_analyzeEvent(data);
Hb_plotEVent;