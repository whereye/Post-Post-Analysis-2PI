function averageF = qb_averageIntensity(rawF, duration,averageF)

    for i = 1:length(duration)
        currentFrame = duration(i);
        currentF =  rawF{1, currentFrame};
        averageF = averageF + currentF;
    end
    averageF = averageF / length(duration);
end