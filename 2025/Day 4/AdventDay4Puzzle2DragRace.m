clear; close all;

nTrials = 10;

input = split(readlines("Day4Input.txt"),"");
input(:,1) = [];
input(:,end) = [];

% Check Functions Work
assert(SolveWhileLoop(input) == 8587);
assert(SolveRecursive(input) == 8587);

WhileTimer = tic;
for TrialIdx = 1:nTrials
    SolveWhileLoop(input);
end
WhileTime = toc(WhileTimer);

RecurTimer = tic;
for TrialIdx = 1:nTrials
    SolveRecursive(input);
end
RecurTime = toc(RecurTimer);

if (WhileTime - RecurTime) < 0
    disp("While Wins")
else
    disp("Recursive Wins")
end

function AnsNumRolls = SolveWhileLoop(input)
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
end

function AnsNumRolls = SolveRecursive(input)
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
end