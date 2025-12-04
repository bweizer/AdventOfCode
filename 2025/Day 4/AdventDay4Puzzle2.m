clear; close all;

input = split(readlines("Day4Input.txt"),"");
input(:,1) = [];
input(:,end) = [];

InitialNumGrid = strcmp(input, "@");
NumGrid = InitialNumGrid;
NumRemoved = -1;
RunningCount = 0;

while NumRemoved ~= 0
    ValidRolls = GetValidRolls(NumGrid);
    NumRemoved = sum(ValidRolls, 'all');
    RunningCount = RunningCount + NumRemoved;
    NumGrid = NumGrid - ValidRolls;

end

AnsNumRolls = RunningCount;

function ValidRollsArray = GetValidRolls(RollArray)
    Kernel = [1, 1, 1;...
            1, -100, 1;...
            1, 1, 1];
    Convolved = conv2(RollArray, Kernel, 'same');
    
    ValidRollsArray = Convolved <= -97;
end