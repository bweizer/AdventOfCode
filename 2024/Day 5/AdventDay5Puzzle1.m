clear; clc; close all;

Rules = readlines("Day5InputRules.txt");
Updates = readlines("Day5InputUpdates.txt");

% Separate rules into 2 column matrix
% Rules = str2double(split(Rules,"|"));

% Separate updates into structure
UpdateArray = cell(length(Updates),1);
for i = 1:1:length(Updates)
    UpdateArray(i) = {str2double(split(Updates(i),','))};
end
Updates = UpdateArray; clear UpdateArray i;

ValidUpdates = {};
RunningTotal = 0;
for UpdateIter = 1:1:length(Updates)
    RuleViolated = false;
    Update = Updates{UpdateIter};
    
    for OuterIter = 1:1:length(Update) - 1
        EarlyUpdatePage = Update(OuterIter);
        for InnerIter = (OuterIter + 1):1:length(Update)
            LaterUpdatePage = Update(InnerIter);

            % Make "LaterUpdatePage | EarlyUpdatePage" and test for
            % presence in Rules
            RuleTest = string(LaterUpdatePage) + "|" + string(EarlyUpdatePage);
            if any(contains(Rules, RuleTest))
                RuleViolated = true;
            end
        end
    end

    % If no rules were violated, add the update to the array of valid
    % updates. Extract the middle number and add it to a running total
    if ~RuleViolated
        ValidUpdates{end+1} = Update;
        MiddleIdx = ceil(length(Update)/2);
        RunningTotal = RunningTotal + Update(MiddleIdx);
    end
end