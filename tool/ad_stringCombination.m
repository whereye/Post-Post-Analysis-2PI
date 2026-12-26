% 该代码用于快速设置特定格式“string：2 3 5 7 11……”的字符串
% Weiyi Ye @ Chenlab, ZIDD 2025/5/20

function stringNote = ad_stringCombination (string, index)
    if isempty(index)
        stringNote = string + "[]";
        return
    end
    strIndex = compose("%d", index);
    joinedStr = strjoin(strIndex, " ");
    stringNote = string + joinedStr;
end