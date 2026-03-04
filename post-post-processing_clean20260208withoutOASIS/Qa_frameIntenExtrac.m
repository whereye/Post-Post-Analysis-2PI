% 该代码用于抽取每一个frame的每一个像素的荧光强度，并保存至data.frameIntensity中
% 注意，该代码需要对应的tiff文件才可以运行

frameIntensity = qa_extractFrameIntensity (data);

% save('frameAnalysis.mat', 'data');