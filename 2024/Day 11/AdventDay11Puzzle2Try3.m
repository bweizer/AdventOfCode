clear; clearAllMemoizedCaches; clc; close all;

input = split(readlines("Day11Input.txt")," ");
input = double(input);
% load("Blink46.mat");
% input = BeforeBlink;

global TargetBlinks
TargetBlinks = 75;

% fh = @ChangeStone;
% memoizedFcn = memoize(fh);
% clearCache(memoizedFcn)

% input = sort(input, 'descend');

tic;
Totals = zeros(length(input),1);
for StoneID = 1:length(input)
% for StoneID = 1
    disp("Stone Number: " + StoneID)
    Totals(StoneID) = GetNumStones(input(StoneID), 1);
end
answer = sum(Totals);
toc



function NumStones = GetNumStones(StoneNum, BlinkNum)
    global TargetBlinks
    persistent memoizedFcn
    % fh = @ChangeStone;
    if isempty(memoizedFcn)
        memoizedFcn = memoize(@GetNumStones);
        memoizedFcn.CacheSize = 1e9;
    end
    % NewStoneNum = memoizedFcn(StoneNum);
    NewStoneNum = ChangeStone(StoneNum);
    if BlinkNum == TargetBlinks
        NumStones = length(NewStoneNum);
    else
        if BlinkNum <= 63
            NumStones = memoizedFcn(NewStoneNum(1), BlinkNum+1);
            if length(NewStoneNum) == 2
                NumStones = NumStones + memoizedFcn(NewStoneNum(2), BlinkNum+1);
            end
        else
            NumStones = GetNumStones(NewStoneNum(1), BlinkNum+1);
            if length(NewStoneNum) == 2
                NumStones = NumStones + GetNumStones(NewStoneNum(2), BlinkNum+1);
            end
        end
    end
end


function NewStoneNum = ChangeStone(OldStoneNum)
    if OldStoneNum == 0
        NewStoneNum = 1;
    elseif rem(numel(num2str(OldStoneNum)), 2) == 0
        NumDigs = numel(num2str(OldStoneNum));
        OldStoneAsStr = num2str(OldStoneNum);
        FirstStone = str2double(OldStoneAsStr(1:(NumDigs/2)));
        SecondStone = str2double(OldStoneAsStr((NumDigs/2+1):end));
        NewStoneNum = [FirstStone; SecondStone];
    else
        NewStoneNum = OldStoneNum * 2024;
    end
end