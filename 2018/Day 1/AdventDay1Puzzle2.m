clear; clc; close all;

input = str2double(readlines("Day1Input.txt"));

currentFreq = 0;
freqRecord = 0;
doubleFreqFound = false;
iter = 1;

while ~doubleFreqFound
    currentFreq = currentFreq + input(iter);
    if any(find(currentFreq == freqRecord))
        doubleFreqFound = true;
    else
        freqRecord(end+1) = currentFreq;
    end


    % Increment the iterator
    iter = iter + 1;
    if iter > length(input)
        iter = 1;
    end
end