clear; clc; close all;

input = readlines("Day1Input.txt");
ConvertedInputs = zeros(length(input),1);
Places = ones(length(input)+1, 1);
Places(1) = 50;
CountZero = 0;
for OrderIdx = 2:length(input)+1
    [~, Number] = splitOrder(input(OrderIdx-1));
    ConvertedInputs(OrderIdx-1) = Number;
    
    TempPlace = Places(OrderIdx-1) + Number;

    while TempPlace < 0 || TempPlace > 99
        if TempPlace < 0
            TempPlace = TempPlace + 100;
        elseif TempPlace > 99
            TempPlace = TempPlace - 100;
        end
    end

    if TempPlace == 0
        CountZero = CountZero + 1;
    end

    Places(OrderIdx) = TempPlace;
end

PassWord = CountZero;

function [Direction, Number] = splitOrder(Order)
    OrderAsChars = convertStringsToChars(Order);
    
    Direction = OrderAsChars(1);
    Number = str2num(OrderAsChars(2:end));

    if strcmp(Direction, 'L') == true
        Number = -1.*Number;
    end
end