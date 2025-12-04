clear; clc; close all;

input = readlines("Day1Puzzle1Input.txt");
input2 = split(input(1:1000), "   ");
list1 = sort(str2double(input2(:,1)));
list2 = sort(str2double(input2(:,2)));

simScore = 0;

for i = 1:1:length(list1)
    num = list1(i);
    simScore = simScore + num*sum(num == list2);
end

disp(simScore)