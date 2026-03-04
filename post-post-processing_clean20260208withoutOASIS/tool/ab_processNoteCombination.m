% 该代码用于快速设置特定格式“index：2 3 5 7 11……”的processNote
% 快乐宝宝系列代码，致力于写一些哪怕大脑没有沟回的哺乳类动物也能看懂的代码
% Weiyi Ye @ Chenlab, ZIDD 2025/5/20

function processNote = ab_processNoteCombination (index)
    strIndex = compose("%d", index);
    joinedStr = strjoin(strIndex, " ");
    processNote = "index: " + joinedStr;
end