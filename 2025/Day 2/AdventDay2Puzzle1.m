clear; clc; close all;

input = split(readlines("Day2Input.txt"),',');
InvalidIds = [];

for RangeIdx = 1:length(input)
    Range = str2double(split(input(RangeIdx),'-'));
    LowBound = Range(1);
    HiBound = Range(2);

    for TestNum = LowBound:HiBound
        TestNumValidBool = IsValid(TestNum);

        if ~TestNumValidBool
            InvalidIds = [InvalidIds; TestNum];
        end
    end
    AnsInvalidSum = sum(InvalidIds);

end



function ValidBool = IsValid(NumIn)
    NumDigits = GetNumDigits(NumIn);

    if mod(NumDigits, 2) == 1
        ValidBool = true;
    else
        HalfNumDigits = NumDigits / 2;
        NumAsString = num2str(NumIn);
        FirstHalf = str2double(NumAsString(1:HalfNumDigits));
        SecHalf = str2double(NumAsString(HalfNumDigits+1 : end));

        if FirstHalf == SecHalf
            ValidBool = false;
        else
            ValidBool = true;
        end
    end
    
end

function NumDigits = GetNumDigits(IntIn)
    NumDigits = fix(abs(log10(abs(IntIn))))+1;
end