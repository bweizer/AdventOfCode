clear; clc; close all;
tic;
input = split(readlines("Day11Input.txt")," ");
input = double(input);

BeforeBlink = input;
for BlinkIdx = 1:1:25
AfterBlink = [];
    for StoneID = 1:1:length(BeforeBlink)
        OldStoneNum = BeforeBlink(StoneID);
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
        AfterBlink = [AfterBlink; NewStoneNum];
    end
    BeforeBlink = AfterBlink;
end

Answer = length(AfterBlink);
toc;