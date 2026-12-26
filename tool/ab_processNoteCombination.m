% 该代码用于快速设置特定格式“index：2 3 5 7 11……”的processNote
% Weiyi Ye @ Chenlab, ZIDD 2025/5/20

function processNote = ab_processNoteCombination (index)
    strIndex = compose("%d", index);
    joinedStr = strjoin(strIndex, " ");
    processNote = "index: " + joinedStr;
end