clear; close all;

input = char(readlines("Day7Input.txt"));
BeamMap = input;
MapSize = size(BeamMap);
PathMap = zeros(MapSize);

for RowIdx = 1:MapSize(1) - 1
    for ColIdx = 1:MapSize(2)
        TargetChar = BeamMap(RowIdx, ColIdx);
        if strcmp(TargetChar, '^')
            PathMap(RowIdx, ColIdx) = NaN;
            if strcmp(BeamMap(RowIdx-1, ColIdx), '|')
                if strcmp(BeamMap(RowIdx, ColIdx-1), '.')
                    BeamMap(RowIdx, ColIdx-1) = '|';
                end
                if strcmp(BeamMap(RowIdx, ColIdx+1), '.')
                    BeamMap(RowIdx, ColIdx+1) = '|';
                end
                PathMap(RowIdx, ColIdx-1) = PathMap(RowIdx, ColIdx-1) + PathMap(RowIdx-1, ColIdx);
                PathMap(RowIdx, ColIdx+1) = PathMap(RowIdx, ColIdx+1) + PathMap(RowIdx-1, ColIdx);
            end
        elseif strcmp(TargetChar, 'S')
            BeamMap(RowIdx+1, ColIdx) = '|';
            PathMap(RowIdx+1, ColIdx) = PathMap(RowIdx+1, ColIdx) + 1;
        end
    end

    for ColIdx = 1:MapSize(2)
        TargetChar = BeamMap(RowIdx, ColIdx);
        TargetCharBelow = BeamMap(RowIdx+1, ColIdx);
        if strcmp(TargetChar, '|') && strcmp(TargetCharBelow, '.')
            BeamMap(RowIdx+1, ColIdx) = '|';
            PathMap(RowIdx+1, ColIdx) = PathMap(RowIdx, ColIdx);
        end
    end
end

AnsNumTimelines = sum(PathMap(end,:));