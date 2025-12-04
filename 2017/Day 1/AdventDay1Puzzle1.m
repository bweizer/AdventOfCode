clear; clc; close all;

input = split(readlines("Day1Input.txt"),"");
input(1) = []; input(end) = input(1);
input = str2double(input);
difference = diff(input);
boolArray = (difference == 0);
answer = sum(input(1:end-1).*boolArray);