clear; clc; close all;
tic;
input = readlines("Day6Input.txt");
inputSize = length(input);

% Turn input into an array of chars
Map = char();
for row = 1:1:length(input)
    vector = String2CharVec(input(row));
    Map(row,:) = vector';

%     if contains(input(row), '^')
%         disp(row)
%     end
end
clear vector row;




% DoesLoop = testMap(Map, inputSize);
numValidObstacles = 0;
for iter = 1:1:length(Map)^2
    NewObstacleMap = Map;
    switch NewObstacleMap(iter)
        case '#'
            continue
        case '^'
            continue
    end
    NewObstacleMap(iter) = '#';
    if testMap(NewObstacleMap, inputSize)
        numValidObstacles = numValidObstacles + 1;
    end
end
disp(toc)

% answer = length(find(Map == 'X'));

function charVector = String2CharVec(stringIn)
    a = split(stringIn,"");
    a(1) = [];
    a(end) = [];
    charVector = char(a);
end

function [row, col] = idx2Coord(idx, gridSize)
    row = mod(idx,gridSize);
    col = ceil(idx./gridSize);
end

function DoesLoop = testMap(Map, inputSize)
DoesLoop = false;
lengthRecord = [];
gIdx = find(Map == '^');
[gRow, gCol] = idx2Coord(gIdx, inputSize);
assert(Map(gRow, gCol) == '^') % Check guard was found
    gOnMap = true;
while gOnMap
    % Check place in front is clear
    try
        switch Map(gRow, gCol)
            case '^'
                switch Map(gRow-1, gCol)
                    case '#'
                        Map(gRow, gCol) = '>';
                        continue
                end
            case '>'
                switch Map(gRow, gCol+1)
                    case '#'
                        Map(gRow, gCol) = 'v';
                        continue
                end
            case '<'
                switch Map(gRow, gCol-1)
                    case '#'
                        Map(gRow, gCol) = '^';
                        continue
                end
            case 'v'
                switch Map(gRow+1, gCol)
                    case '#'
                        Map(gRow, gCol) = '<';
                        continue
                end
        end
    end

    % Move the guard
    try
        switch Map(gRow, gCol)
            case '^'
                Map(gRow-1, gCol) = '^';
                Map(gRow, gCol) = 'X';
                gRow = gRow - 1;
            case '>'
                Map(gRow, gCol+1) = '>';
                Map(gRow, gCol) = 'X';
                gCol = gCol + 1;
            case '<'
                Map(gRow, gCol-1) = '<';
                Map(gRow, gCol) = 'X';
                gCol = gCol - 1;
            case 'v'
                Map(gRow+1, gCol) = 'v';
                Map(gRow, gCol) = 'X';
                gRow = gRow + 1;
        end
    catch
        switch Map(gRow, gCol)
            case '^'
                Map(gRow, gCol) = 'X';
            case '>'
                Map(gRow, gCol) = 'X';
            case '<'
                Map(gRow, gCol) = 'X';
            case 'v'
                Map(gRow, gCol) = 'X';
        end
        gOnMap = false;
    end
    if any(size(Map) ~= [inputSize, inputSize])
        Map = Map(1:inputSize, 1:inputSize);
        gOnMap = false;
    end

    lengthRecord(end+1) = length(find(Map == 'X'));
    if length(lengthRecord) > 10000 && mean(lengthRecord(end-2000:end)) == lengthRecord(end)
        DoesLoop = true;
        break
    end
end

end