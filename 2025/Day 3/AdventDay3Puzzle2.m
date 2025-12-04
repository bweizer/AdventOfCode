clear; close all;

input = split(readlines("Day3Input.txt"),',');
JoltageList = zeros(length(input),1);

NumBattsOn = 12; % Given from puzzle

for BankIdx = 1:length(input)
    Bank = input(BankIdx);
    TurnOn = zeros(NumBattsOn,2);
    [FirstBattNum, FirstBattPos] = GetFirstBatt(Bank);
    TurnOn(1,:) = [FirstBattNum, FirstBattPos];
    TurnOnStr = string(FirstBattNum);

    for BattIdx = 2:length(TurnOn)
        PrevBattPos = TurnOn(BattIdx-1, 2);
        CroppedBank = CropBank(NumBattsOn, Bank, BattIdx, PrevBattPos);
        [NextBattNum, NextBattPos] = GetNextBatt(CroppedBank, PrevBattPos);

        TurnOn(BattIdx, :) = [NextBattNum, NextBattPos];
        TurnOnStr = append(TurnOnStr, string(NextBattNum));
    end


    Joltage = str2double(TurnOnStr);
    JoltageList(BankIdx) = Joltage;
end

AnsTotalJoltage = sum(JoltageList);

function [FirstBattNum, FirstBattPos] = GetFirstBatt(BankString)
    BankSplit = split(BankString,"");
    BankSplit = BankSplit(2:end-1);
    BankNum = str2double(BankSplit(1:(end - 12)));

    FirstBattNum = max(BankNum);

    MaxNumLocs = find(BankNum == FirstBattNum);
    FirstBattPos = MaxNumLocs(1);

end

function CroppedBank = CropBank(NumBattsOn, BankString, BattId, PrevBattPos)
    BankSplit = split(BankString,"");
    BankSplit = BankSplit(2:end-1);
    EndLength = NumBattsOn - BattId;
    CroppedBank = str2double(BankSplit(PrevBattPos+1 : end-EndLength));

end

function [BattNum, BattPos] = GetNextBatt(CroppedBank, PrevBattPos)
    BattNum = max(CroppedBank);
    MaxNumLocs = find(CroppedBank == BattNum);
    BattPos = MaxNumLocs(1) + PrevBattPos;
end