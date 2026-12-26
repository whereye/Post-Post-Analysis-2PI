function name = qd_fileNameCombination(duration, type)
    start_end = [duration(1), duration(end)];
    start_end_string = compose("%d", start_end);
    string = strjoin(start_end_string, " ");
    name = type + string + " - ";
end