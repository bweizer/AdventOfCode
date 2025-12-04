clear; clc; close all;

input = readlines("Day1Input.txt");
ConvertedInputs = zeros(length(input),1);
Places = ones(length(input)+1, 1);
Places(1) = 50;
CountZeroAll = zeros(length(input),1);
for OrderIdx = 2:length(input)+1
    CountZero = 0;
    [~, Number, NumRevs] = splitOrder(input(OrderIdx-1));
    ConvertedInputs(OrderIdx-1) = Number;
    
    CountZero = CountZero + NumRevs;

    TempPlace = Places(OrderIdx-1) + Number;

    while TempPlace < 0 || TempPlace > 99
        if abs(TempPlace) ~= 100
            CountZero = CountZero + 1;
        end
        if TempPlace < 0
            TempPlace = TempPlace + 100;
        elseif TempPlace > 99
            TempPlace = TempPlace - 100;
        end
        
    end

    if TempPlace == 0
        CountZero = CountZero + 1;
    end

    if Number < 0 && Places(OrderIdx-1) == 0
        CountZero = CountZero - 1;
    end

    Places(OrderIdx) = TempPlace;
    CountZeroAll(OrderIdx-1) = CountZero;
end

PassWord = sum(CountZeroAll);

function [Direction, FinalNumber, NumRevs] = splitOrder(Order)
    OrderAsChars = convertStringsToChars(Order);
    
    Direction = OrderAsChars(1);
    Number = str2num(OrderAsChars(2:end));

    NumRevs = floor(abs(Number)/100);
    FinalNumber = mod(Number, 100);

    if strcmp(Direction, 'L') == true
        FinalNumber = -1.*FinalNumber;
    end
end