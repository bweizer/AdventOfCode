clear; clc; close all;
tic;
input = readlines("Day4Input.txt");

rowLength = length(input);

% % Count how many 'XMAS' or 'SAMX' are in each string
% RunningCount = RunningCount + sum(count(input, "XMAS"));
% RunningCount = RunningCount + sum(count(input, "SAMX"));
% 
% % Turn input into 2D array of characters
% rotatedChars = char();
% for row = 1:1:length(input)
%     rowAsChars = convertStringsToChars(input(row));
%     charColumn = rowAsChars';
%     rotatedChars = [rotatedChars, charColumn];
% 
% end
% rotatedPuzzle = convertCharsToStrings(cellstr(rotatedChars));
% 
% % % Count how many 'XMAS' or 'SAMX' are in each string
% RunningCount = RunningCount + sum(count(rotatedPuzzle, "XMAS"));
% RunningCount = RunningCount + sum(count(rotatedPuzzle, "SAMX"));

% Turn input into single line
singleLine = char();
for row = 1:1:length(input)
    rowAsChars = convertStringsToChars(input(row));
    rowAsChars = [rowAsChars, 'O'];
    singleLine = [singleLine, rowAsChars];
    
end
singleLine = convertCharsToStrings(singleLine);

NewCount = 0;
pat1 = "XMAS"; % Horizontal Forwards
pat2 = "SAMX"; % Horizontal Backwards
pat3 = "X" + lettersPattern(rowLength) + "M" + lettersPattern(rowLength) + "A" + lettersPattern(rowLength) + "S";% Vertical Forwards
pat4 = "S" + lettersPattern(rowLength) + "A" + lettersPattern(rowLength) + "M" + lettersPattern(rowLength) + "X";% Vertical Backwards
pat5 = "X" + lettersPattern(rowLength+1) + "M" + lettersPattern(rowLength+1) + "A" + lettersPattern(rowLength+1) + "S";% Top Left 2 Bot Right
pat6 = "S" + lettersPattern(rowLength+1) + "A" + lettersPattern(rowLength+1) + "M" + lettersPattern(rowLength+1) + "X";% Bot Right 2 Top Left
pat7 = "X" + lettersPattern(rowLength-1) + "M" + lettersPattern(rowLength-1) + "A" + lettersPattern(rowLength-1) + "S";% Top Right 2 Bot Left
pat8 = "S" + lettersPattern(rowLength-1) + "A" + lettersPattern(rowLength-1) + "M" + lettersPattern(rowLength-1) + "X";% Bot Left 2 Top Right

allPats = [pat1; pat2; pat3; pat4; pat5; pat6; pat7; pat8];
for patIdx = 1:1:length(allPats)
    NewCount = NewCount + length(strfind(singleLine, allPats(patIdx)));
end
TotalCount = NewCount
toc
%% Testing Section
% clear; clc;
% input = ["XXXX"; "MMMM"; "AAAA"; "SSSS"];
% 
% singleLine = char();
% for row = 1:1:length(input)
%     rowAsChars = convertStringsToChars(input(row));
%     rowAsChars = [rowAsChars, 'O'];
%     singleLine = [singleLine, rowAsChars];
% 
% end
% singleLine = convertCharsToStrings(singleLine);
% 
% NewCount = 0;
% pat1 = "XMAS"; % Horizontal Forwards
% pat2 = "SAMX"; % Horizontal Backwards
% pat3 = "X" + lettersPattern(4) + "M" + lettersPattern(4) + "A" + lettersPattern(4) + "S";% Vertical Forwards
% pat4 = "S" + lettersPattern(4) + "A" + lettersPattern(4) + "M" + lettersPattern(4) + "X";% Vertical Backwards
% NewCount = NewCount + count(singleLine, pat1);
% NewCount = NewCount + count(singleLine, pat2);
% NewCount = NewCount + length(strfind(singleLine, pat3));