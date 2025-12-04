clear; clc; close all;

input = readlines("Day2Input.txt");


numTwo = 0;
numThree = 0;
for iter = 1:1:length(input)
    line = input(iter);
    splitLine = String2CharVec(line);
    numOccur = groupcounts(splitLine);
    if any(find(numOccur == 2))
        numTwo = numTwo + 1;
    end
    if any(find(numOccur == 3))
        numThree = numThree + 1;
    end
end

answer = numTwo.*numThree;

function charVector = String2CharVec(stringIn)
    a = split(stringIn,"");
    a(1) = [];
    a(end) = [];
    charVector = char(a);
end