clear; clc; close all;

input = readlines("Day3Input.txt");

pat = "mul(" + digitsPattern(1,3) + "," + digitsPattern(1,3) + ")";

runningTotal = 0;

for i = 1:1:length(input)-1
    newStr = extract(input(i), pat);
    newStr = erase(newStr, "mul(");
    newStr = erase(newStr, ")");
    newStr = split(newStr,',');
    numLists = str2double(newStr);
    runningTotal = runningTotal + sum(numLists(:,1).*numLists(:,2));
end