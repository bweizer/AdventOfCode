clear; clc; close all;

tic
input = readlines("Day1Puzzle1Input.txt");
input2 = split(input(1:1000), "   ");
list1 = sort(str2double(input2(:,1)));
list2 = sort(str2double(input2(:,2)));
difference = abs(list1 - list2);
disp(sum(difference))