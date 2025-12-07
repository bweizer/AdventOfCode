clear; close all;

input = readlines("Day6Input.txt");
AllNums = [];
for LineIdx = 1:length(input) - 1
    SplitLine = split(input(LineIdx), whitespacePattern);
    SplitLine = SplitLine(strlength(SplitLine) > 0);
    LineAsNums = str2double(SplitLine)';
    AllNums = [AllNums; LineAsNums];
end

OpLine = split(input(end), whitespacePattern);
OpLine = OpLine(strlength(OpLine) > 0);

NumEqs = size(AllNums);
NumEqs = NumEqs(2);

AnswerList = zeros(1, NumEqs);

for EqIdx = 1:NumEqs
    EqNums = AllNums(:, EqIdx);
    EqOp = OpLine(EqIdx);
    if strcmp(EqOp, "+")
        AnswerList(EqIdx) = sum(EqNums);
    elseif strcmp(EqOp, "*")
        AnswerList(EqIdx) = prod(EqNums);
    else
        error("Operations Failed")
    end
end

AnsSumAll = sum(AnswerList);