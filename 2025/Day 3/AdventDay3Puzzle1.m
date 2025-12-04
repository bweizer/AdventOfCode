clear; close all;

input = split(readlines("Day3Input.txt"),',');
JoltageList = zeros(length(input),1);

for BankIdx = 1:length(input)
    Bank = input(BankIdx);
    [FirstBattNum, FirstBattPos] = GetFirstBatt(Bank);
    [SecBattNum, SecBattPos] = GetSecBatt(Bank, FirstBattPos);

    Joltage = str2double(string(FirstBattNum) + string(SecBattNum));
    JoltageList(BankIdx) = Joltage;
end

AnsTotalJoltage = sum(JoltageList);

function [FirstBattNum, FirstBattPos] = GetFirstBatt(BankString)
    BankSplit = split(BankString,"");
    BankSplit = BankSplit(2:end-1);
    BankNum = str2double(BankSplit(1:(end - 1)));

    FirstBattNum = max(BankNum);

    MaxNumLocs = find(BankNum == FirstBattNum);
    FirstBattPos = MaxNumLocs(1);

end

function [SecBattNum, SecBattPos] = GetSecBatt(BankString, FirstBattPos)
    BankSplit = split(BankString,"");
    BankSplit = BankSplit(2:end-1);
    BankNum = str2double(BankSplit(FirstBattPos+1 : end));

    SecBattNum = max(BankNum);

    MaxNumLocs = (find(BankNum == SecBattNum));
    SecBattPos = MaxNumLocs(1) + FirstBattPos;

end