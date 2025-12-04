clear; clc; close all;

input = readlines("Day7Input.txt");
RunningTotal = 0;
for EqnIter = 1:1:length(input)
    Eqn = split(input(EqnIter),':');
    EqnSol = str2double(Eqn(1));
    EqnParams = str2double(split(strip(Eqn(2))," "));
    AllSols = doTheThing(EqnParams);
    if any(AllSols == EqnSol)
        RunningTotal = RunningTotal + EqnSol;
    end
end

function AllSols = AddMulConcat(ParamTouple)
    AddSol = ParamTouple(1) + ParamTouple(2);
    MulSol = ParamTouple(1) * ParamTouple(2);
    ConcatSol = ConcatNums(ParamTouple(1), ParamTouple(2));
    AllSols = [AddSol; MulSol; ConcatSol];
end

function totals = doTheThing(ParamVec)
    if length(ParamVec) == 2
        totals = AddMulConcat(ParamVec);
    else
        AllSols = AddMulConcat(ParamVec(1:2));
        total1 = doTheThing([AllSols(1); ParamVec(3:end)]);
        total2 = doTheThing([AllSols(2); ParamVec(3:end)]);
        total3 = doTheThing([AllSols(3); ParamVec(3:end)]);
        totals = [total1; total2; total3];
    end
end

function CombinedNum = ConcatNums(num1, num2)
    num1 = string(num1);
    num2 = string(num2);
    CombinedNum = str2double(append(num1, num2));
end