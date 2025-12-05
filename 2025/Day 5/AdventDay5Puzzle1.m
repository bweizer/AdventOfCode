clear; close all;

input = readlines("Day5Input.txt");
EmptyLine = find(strcmp(input, ""));

% Get Fresh Ranges
FreshRanges = input(1:EmptyLine - 1);
FreshRanges = str2double(split(FreshRanges, '-'));
% FreshList = [];
% FreshLen = 0;
% for RangeIdx = 1:length(FreshRanges)
%     SingleRange = FreshRanges(RangeIdx, 1) : FreshRanges(RangeIdx, 2);
%     FreshList = [FreshList; SingleRange'];
% end
% FreshList = unique(FreshList);

% Get Available
Available = input(EmptyLine+1 : end);
Available = str2double(Available);
AvailAndFreshAll = [];

for RangeIdx = 1:length(FreshRanges)
    TestRange = FreshRanges(RangeIdx, :);
    IDInRange = TestIsBetween(Available, TestRange(1), TestRange(2));
    AvailAndFresh = Available .* IDInRange;
    AvailAndFresh(AvailAndFresh == 0) = [];
    AvailAndFreshAll = unique([AvailAndFreshAll; AvailAndFresh]);
end

AnsNumFresh = length(AvailAndFreshAll);

% % Loop through Available
% AvailAndFresh = [];
% for AvailIdx = 1:length(Available)
% 
% end
% 
% AnsNumAvailAndFresh = length(AvailAndFresh);
    
function InRangeOut = TestIsBetween(Vector, lb, ub)
    RangeLB = Vector >= lb;
    RangeUB = Vector <= ub;
    InRangeOut = (RangeLB + RangeUB) == 2;
end

