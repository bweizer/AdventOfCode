clear; close all;

input = readlines("Day6Input.txt");
Nums = string(rot90(char(input(1:end - 1))));
Nums = str2double(string(Nums));
Nums(end+1) = NaN;

OpLine = split(input(end), whitespacePattern);
OpLine = OpLine(strlength(OpLine) > 0);
OpLine = flip(OpLine);

NumEqs = length(OpLine);

AnswerList = zeros(1, NumEqs);
CopyNumsList = Nums;

for EqIdx = 1:NumEqs
    [EqNums, CopyNumsList] = ExtractEqNums(CopyNumsList);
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

function [EqNums, CroppedList] = ExtractEqNums(NumList)
    NaNIdx = find(isnan(NumList));
    FirstNanIdx = NaNIdx(1);
    EqNums = NumList(1:FirstNanIdx-1);
    CroppedList = NumList(FirstNanIdx+1:end);
    if ~isempty(CroppedList > 0)
        while isnan(CroppedList(1))
            CroppedList(1) = [];
        end
    end
end
