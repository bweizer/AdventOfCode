clear; clc; close all;

global THScore
THScore = 0;
global Star
Star = [1, 0; -1, 0; 0, 1; 0, -1];

input = split(readlines("Day10Input.txt"),"");
input = double(input);
input = input(:, (2):(end-1));

[THRows, THCols] = find(~input);

THScoreList = zeros(length(THRows), 1);

for THIdx = 1:1:length(THRows)
    PathUp(input, [THRows(THIdx),THCols(THIdx)], 0)
    THScoreList(THIdx) = THScore;
    THScore = 0;
end

Answer = sum(THScoreList);


function PathUp(input, Loc, Elev)
    global Star
    global THScore
    global LocalMap
    if Elev == 0
        LocalMap = input;
    end
    for StarIdx = 1:1:height(Star)
        Displacement = Star(StarIdx, :);
        TestLoc = Loc + Displacement;

        if TestLoc(1) >= 1 && TestLoc(2) >= 1 && TestLoc(1) <= height(input) && TestLoc(2) <= width(input)
            TestElev = LocalMap(TestLoc(1), TestLoc(2));
            if Elev == 8 && TestElev == 9
                THScore = THScore + 1;
                % LocalMap(TestLoc(1), TestLoc(2)) = -1;
            elseif TestElev == Elev + 1
                PathUp(LocalMap, TestLoc, TestElev);
            end
        end


    end

end