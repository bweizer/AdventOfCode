clear; close all;

input = char(readlines("Day7Input.txt"));
BeamMap = input;
MapSize = size(BeamMap);
SplitCounter = 0;

for RowIdx = 1:MapSize(1) - 1
    for ColIdx = 1:MapSize(2)
        TargetChar = BeamMap(RowIdx, ColIdx);
        if strcmp(TargetChar, '^')
            if strcmp(BeamMap(RowIdx-1, ColIdx), '|')
                SplitCounter = SplitCounter + 1;
                if strcmp(BeamMap(RowIdx, ColIdx-1), '.')
                    BeamMap(RowIdx, ColIdx-1) = '|';
                end
                if strcmp(BeamMap(RowIdx, ColIdx+1), '.')
                    BeamMap(RowIdx, ColIdx+1) = '|';
                end
            end
        elseif strcmp(TargetChar, 'S')
            BeamMap(RowIdx+1, ColIdx) = '|';
        end
    end

    for ColIdx = 1:MapSize(2)
        TargetChar = BeamMap(RowIdx, ColIdx);
        TargetCharBelow = BeamMap(RowIdx+1, ColIdx);
        if strcmp(TargetChar, '|') && strcmp(TargetCharBelow, '.')
            BeamMap(RowIdx+1, ColIdx) = '|';
        end
    end
end