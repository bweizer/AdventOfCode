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

function BothSols = AddAndMul(ParamTouple)
    AddSol = ParamTouple(1) + ParamTouple(2);
    MulSol = ParamTouple(1) * ParamTouple(2);
    BothSols = [AddSol; MulSol];
end

function totals = doTheThing(ParamVec)
    if length(ParamVec) == 2
        totals = AddAndMul(ParamVec);
    else
        BothSols = AddAndMul(ParamVec(1:2));
        total1 = doTheThing([BothSols(1); ParamVec(3:end)]);
        total2 = doTheThing([BothSols(2); ParamVec(3:end)]);
        totals = [total1; total2];
    end
end