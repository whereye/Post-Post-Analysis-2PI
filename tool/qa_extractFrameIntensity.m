% 该方法用于提取每一个frame的每一个像素的intensity，体现的形式为512*512 double
% 该double存放于一个cell中，即frameIntensity（1*numFrames cell）
function frameIntensity = qa_extractFrameIntensity (data)

    num_blocks = data.numFrames;
    frameIntensity = {};
    
    for j = progress(1:num_blocks)
        tc = double(imread(data.filename,j));
        frameIntensity{1,j} = tc;
    end

    data.frameIntensity = frameIntensity;
end