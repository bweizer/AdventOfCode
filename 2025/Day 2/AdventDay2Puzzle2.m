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
    ValidBool = true;

    for RepLength = 1:floor(NumDigits / 2)
        if mod(NumDigits, RepLength) == 0
            NumAsString = num2str(NumIn);
            NumReps = NumDigits / RepLength;
            SplitNum = [];
            for RepIdx = 1:NumReps
                CutString = str2double(NumAsString(1:RepLength));
                SplitNum = [SplitNum; CutString];
                NumAsString = NumAsString(RepLength+1 : end);
            end
            if all(SplitNum == SplitNum(1))
                ValidBool = false;
            end
        end
    end
    
end

function NumDigits = GetNumDigits(IntIn)
    NumDigits = fix(abs(log10(abs(IntIn))))+1;
end