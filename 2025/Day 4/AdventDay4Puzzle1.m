clear; close all;

input = split(readlines("Day4Input.txt"),"");
input(:,1) = [];
input(:,end) = [];

NumGrid = strcmp(input, "@");
Kernel = [1, 1, 1;...
        1, -100, 1;...
        1, 1, 1];
Convolved = conv2(NumGrid, Kernel, 'same');

ValidRolls = Convolved <= -97;

AnsNumRolls = sum(ValidRolls,'all');