clear; close all;

input = readlines("Day5Input.txt");
EmptyLine = find(strcmp(input, ""));

% Get Fresh Ranges
FreshRanges = input(1:EmptyLine - 1);
FreshRanges = str2double(split(FreshRanges, '-'));
FreshRanges = sortrows(FreshRanges);

RangeIdx = 2;
BeforeSort = [];
while ~isequal(BeforeSort, FreshRanges)
    BeforeSort = FreshRanges;
    while RangeIdx <= length(FreshRanges)
        if FreshRanges(RangeIdx, 1) <= FreshRanges(RangeIdx-1, 2)
            if FreshRanges(RangeIdx, 2) > FreshRanges(RangeIdx-1, 2)
                FreshRanges(RangeIdx-1, 2) = FreshRanges(RangeIdx, 2);
            end
            FreshRanges(RangeIdx, :) = [];
            RangeIdx = RangeIdx - 2;
            if RangeIdx == 0
                RangeIdx = RangeIdx + 1;
            end
        end
        RangeIdx = RangeIdx + 1;
    end
end

MinID = FreshRanges(1,1);
MaxID = FreshRanges(end, 2);


Differences = FreshRanges(:,2) - FreshRanges(:,1);
NumInRange = sum(Differences, 'all') + length(FreshRanges);


function InRangeOut = TestIsBetween(Vector, lb, ub)
    RangeLB = Vector >= lb;
    RangeUB = Vector <= ub;
    InRangeOut = (RangeLB + RangeUB) == 2;
end

