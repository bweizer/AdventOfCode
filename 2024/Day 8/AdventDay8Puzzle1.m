clear; clc; close all;
    
input = readlines("Day8Input.txt");

% Turn input into an array of chars
Map = char();
for row = 1:1:length(input)
    vector = String2CharVec(input(row));
    Map(row,:) = vector';
end
clear vector row;
MapSize = length(input);
AntinodeMap = zeros(MapSize);
MapCopy = Map;

Frequencies = unique(Map);
Frequencies(Frequencies == '.') = [];

runningIdeal = 0;
runningOffMap = 0;
doubleCounts = 0;

for FreqIter = 1:1:length(Frequencies)
    priorAnts = sum(AntinodeMap, 'all');
    OffMapAnts = 0;
    AntsAdded = 0;
    minimap = zeros(MapSize);
    Freq = Frequencies(FreqIter);
    if length(find(Map==Freq))==1
        disp(Freq)
    end
    [rows, cols] = idx2Coord(find(Map == Freq), MapSize);

    if length(rows) > 1

        for LeftIter = 1:1:length(rows)-1
            for RightIter = LeftIter+1:1:length(rows)
                [rise, run] = getSlope([rows(LeftIter);rows(RightIter)],[cols(LeftIter);cols(RightIter)]);
                
                % Place First Antinode
%                 A1row = rows(LeftIter) + rise;
%                 A1col = cols(LeftIter) - run;
                A1row = rows(RightIter) + 2*rise;
                A1col = cols(RightIter) - 2*run;
                if all([A1row,A1col] > 0) && all([A1row,A1col] <= MapSize)
                    AntinodeMap(A1row, A1col) = AntinodeMap(A1row, A1col) + 1;
                    minimap(A1row, A1col) = minimap(A1row, A1col) + 1;
                    if MapCopy(A1row, A1col) == '#'
                        doubleCounts = doubleCounts + 1;
                    elseif MapCopy(A1row, A1col)
                        MapCopy(A1row, A1col) = '#';
                    end
                    AntsAdded = AntsAdded + 1;
                elseif any([A1row,A1col] < 1) || any([A1row,A1col] > MapSize)
                    OffMapAnts = OffMapAnts + 1;
                end

                % Place Second Antinode
                A2row = rows(RightIter) - rise;
                A2col = cols(RightIter) + run;
%                 A2row = rows(LeftIter) - 2*rise;
%                 A2col = cols(LeftIter) + 2*run;
                if all([A2row,A2col] > 0) && all([A2row,A2col] <= MapSize)
                    AntinodeMap(A2row, A2col) = AntinodeMap(A2row, A2col) + 1;
                    minimap(A2row, A2col) = minimap(A2row, A2col) + 1;
                    if MapCopy(A2row, A2col) == '#'
                        doubleCounts = doubleCounts + 1;
                    else
                        MapCopy(A2row, A2col) = '#';
                    end
                    AntsAdded = AntsAdded + 1;
                elseif any([A2row,A2col] < 1) || any([A2row,A2col] > MapSize)
                    OffMapAnts = OffMapAnts + 1;
                end
            end
        end
        
    else
        disp(Freq)
    end
    postAnts = sum(AntinodeMap, 'all');
%     assert((priorAnts + AntsAdded) == postAnts)
    runningOffMap = runningOffMap + OffMapAnts;
    runningIdeal = runningIdeal + nchoosek(length(rows),2)*2;
end
ALocs = find(MapCopy == '#');
answer2 = length(ALocs);
answer = sum(AntinodeMap > 0, 'all');
assert(answer == answer2)
assert(answer + runningOffMap + doubleCounts == runningIdeal)

function [rise, run] = getSlope(rows, cols)
    rise = -diff(rows);
    run = diff(cols);
end