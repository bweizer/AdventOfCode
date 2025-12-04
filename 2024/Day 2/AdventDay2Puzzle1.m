clear; clc; close all;

input = readlines("Day2Input.txt");

numSafe = 0;
safeCase = 1;

for i = 1:1:1000
    input2 = textscan(input(i),'%f','Delimiter',' ');
    numArray = input2{1}';
    differences = diff(numArray);

    % Tests for strict increasing or strict decreasing
    if ~(all(differences>=0) || all(differences<=0))
        safeCase = 0;
    end

    % Test for difference between 1 and 3
    numBetween = all((abs(differences) >= 1)) && all((abs(differences) <= 3));
    if numBetween == 0
        safeCase = 0;
    end


    if safeCase == 1
        numSafe = numSafe + 1;
    else
        safeCase = 1;
    end
end
