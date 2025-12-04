clear; clc; close all;

input = readlines("Day3Input.txt");

locPat = digitsPattern(1,3) + "," + digitsPattern(1,3);
sizePat = digitsPattern(1,3) + "x" + digitsPattern(1,3);

fabric = zeros(1200);

for claimIter = 1:1:length(input)
    claim = input(claimIter);
    loc = str2double(split(extract(claim, locPat),','));
    clSize = str2double(split(extract(claim, sizePat),'x'));

    clArray = ones(clSize(2), clSize(1));
    fabric(loc(2) + 1: loc(2) + clSize(2), loc(1) + 1: loc(1) + clSize(1)) = fabric(loc(2) + 1: loc(2) + clSize(2), loc(1) + 1: loc(1) + clSize(1)) + clArray;
end

for claimIter = 1:1:length(input)
    claim = input(claimIter);
    loc = str2double(split(extract(claim, locPat),','));
    clSize = str2double(split(extract(claim, sizePat),'x'));

    clArray = ones(clSize(2), clSize(1));
    if(fabric(loc(2) + 1: loc(2) + clSize(2), loc(1) + 1: loc(1) + clSize(1))) == clArray
        answer = claimIter;
        break
    end
end