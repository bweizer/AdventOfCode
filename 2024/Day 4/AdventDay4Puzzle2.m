clear; clc; close all;
tic;
input = readlines("Day4Input.txt");

NewCount = 0;
rowLength = length(input);

% Turn input into single line
singleLine = char();
for row = 1:1:length(input)
    rowAsChars = convertStringsToChars(input(row));
    rowAsChars = [rowAsChars, 'O'];
    singleLine = [singleLine, rowAsChars];
    
end
singleLine = convertCharsToStrings(singleLine);

% Define all the patterns
pat1 = "M" + lettersPattern(1) + "M" + lettersPattern(rowLength-1) + "A" + lettersPattern(rowLength-1) + "S" + lettersPattern(1) + "S";% M on top
pat2 = "M" + lettersPattern(1) + "S" + lettersPattern(rowLength-1) + "A" + lettersPattern(rowLength-1) + "M" + lettersPattern(1) + "S";% M on left
pat3 = "S" + lettersPattern(1) + "M" + lettersPattern(rowLength-1) + "A" + lettersPattern(rowLength-1) + "S" + lettersPattern(1) + "M";% M on right
pat4 = "S" + lettersPattern(1) + "S" + lettersPattern(rowLength-1) + "A" + lettersPattern(rowLength-1) + "M" + lettersPattern(1) + "M";% M on bot

% Run through and count
allPats = [pat3; pat1; pat2; pat4];
PatCounts = zeros(length(allPats), 1);
for patIdx = 1:1:length(allPats)
    LoopCount = length(strfind(singleLine, allPats(patIdx)));
    PatCounts(patIdx) = LoopCount;
    NewCount = NewCount + length(strfind(singleLine, allPats(patIdx)));
end
TotalCount = NewCount
toc