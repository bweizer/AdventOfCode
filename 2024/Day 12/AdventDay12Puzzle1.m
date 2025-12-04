clear; clc; close all;

input = readlines("Day12Test1Input.txt");
NumInput = double(char(input));

RegionIDs = unique(NumInput);

for IDidx = 1:length(RegionIDs)
    ID = RegionIDs(IDidx);
    TempFieldSize = size(NumInput) + [2, 2];
    TempField = zeros(TempFieldSize);
    TempField(2:end-1, 2:end-1) = (NumInput == ID);

end