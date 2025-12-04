clear; close all;

input = split(readlines("Day4Input.txt"),"");
input(:,1) = [];
input(:,end) = [];

InitialNumGrid = strcmp(input, "@");
AnsNumRolls = GetValidNumRolls(InitialNumGrid);

function TotalValidRolls = GetValidNumRolls(RollArray)
    Kernel = [1, 1, 1;...
            1, -100, 1;...
            1, 1, 1];
    Convolved = conv2(RollArray, Kernel, 'same');
    
    ValidRollsArray = Convolved <= -97;
    NumValidRolls = sum(ValidRollsArray, 'all');
    if NumValidRolls == 0
        TotalValidRolls = NumValidRolls;
    else
        RollArrayAfterRemove = RollArray - ValidRollsArray;
        TotalValidRolls = NumValidRolls + GetValidNumRolls(RollArrayAfterRemove);
    end
end