clear; clc; close all;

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

gIdx = find(Map == '^');
[gRow, gCol] = idx2Coord(gIdx, inputSize);
assert(Map(gRow, gCol) == '^') % Check guard was found

% Move the guard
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
%     try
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
%     catch
%         switch Map(gRow, gCol)
%             case '^'
%                 Map(gRow, gCol) = 'X';
%             case '>'
%                 Map(gRow, gCol) = 'X';
%             case '<'
%                 Map(gRow, gCol) = 'X';
%             case 'v'
%                 Map(gRow, gCol) = 'X';
%         end
%         gOnMap = false;
%     end
    if any(size(Map) ~= [inputSize, inputSize])
        Map = Map(1:inputSize, 1:inputSize);
        gOnMap = false;
    end
end

answer = length(find(Map == 'X'));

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