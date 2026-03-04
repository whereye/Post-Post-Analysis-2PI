
dataMatrix = data.DFF;
% dataMatrix = data.oasis.denoisedF;
c =2;
% data.GCaMPevent = pa_extractGCaMPevents(data, c, dataMatrix);
data.GCaMPevent = pa_extractGCaMPevents_MAD_MAD(data, c, dataMatrix);
% data.GCaMPevent = pa_extractGCaMPevents_Mean_MAD(data, c, dataMatrix);
data = pb_analyzeEvent(data);
Hb_plotEVent;