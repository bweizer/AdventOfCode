clear; clc; close all;

input = split(readlines("Day1Input.txt"),"");
input(1) = []; input(end) = [];
input = str2double(input);
firstHalf = input(1:length(input)/2);
secondHalf = input((length(input)/2+1): end);
boolArray = ((firstHalf - secondHalf) == 0);
answer = sum(firstHalf.*boolArray).*2;