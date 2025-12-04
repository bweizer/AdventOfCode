clear; clc; close all;

input = readlines("puzzleOneInput.txt");
% input = "six1mpffbnbnnlxthree";
result = 0;

for i = 1:1:1000
    line = convertStringsToChars(input(i));
    % line = convertStringsToChars(input);
    % split = num2cell(line);
    for k = line
        if isempty(str2num(k)) == 0
            if isreal(str2num(k))
                fnum = k;
                break
            end
        end
    end
    for k = flip(line)
        if isempty(str2num(k)) == 0
            if isreal(str2num(k))
                lnum = k;
                break
            end
        end
    end

    intResult = str2num(strcat(fnum, lnum));
    result = result + intResult;
    clear fnum; clear lnum;
end