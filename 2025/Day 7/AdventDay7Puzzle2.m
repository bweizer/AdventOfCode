clear; close all;

input = char(readlines("Day7Input.txt"));
BeamMap = input;
MapSize = size(BeamMap);

PartStartPos = [3, find(BeamMap(1,:)== 'S')];

NumTimelines = GetNumTimelinesAfterSplit(BeamMap, PartStartPos);

function NumTimelines = GetNumTimelinesAfterSplit(BeamMap, SplitterPos)
NumTimelines = 0;
% Check Left
LeftIdx = SplitterPos(2) - 1;
LeftCol = BeamMap(:,LeftIdx);
SpPos = find(LeftCol == '^');
SpPos(SpPos < SplitterPos(1)) = [];
if ~isempty(SpPos)
    LeftSplitterPos = [SpPos(1), LeftIdx];
    NumTimelines = NumTimelines + GetNumTimelinesAfterSplit(BeamMap, LeftSplitterPos);
else
    NumTimelines = NumTimelines + 1;
end

% Check Right
RightIdx = SplitterPos(2) + 1;
RightCol = BeamMap(:,RightIdx);
SpPos = find(RightCol == '^');
SpPos(SpPos < SplitterPos(1)) = [];
if ~isempty(SpPos)
    RightSplitterPos = [SpPos(1), RightIdx];
    NumTimelines = NumTimelines + GetNumTimelinesAfterSplit(BeamMap, RightSplitterPos);
else
    NumTimelines = NumTimelines + 1;
end


end