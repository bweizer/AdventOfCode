clear; clc; close all;

DiskMap = split(readlines("Day9Input.txt"),"");
DiskMap(1) = []; DiskMap(end) = [];
DiskMap = str2double(DiskMap);

Disk = [];
isOdd = true;

for Iter = 1:1:length(DiskMap)
    if isOdd
        ID = (Iter-1)./2';
        dataBlock = ones(DiskMap(Iter),1).*ID;
        Disk = [Disk; dataBlock];
        isOdd = false;
    else
        freeBlock = NaN(DiskMap(Iter),1);
        Disk = [Disk; freeBlock];
        isOdd = true;
    end
end

for Iter = 1:1:length(Disk)
    if Iter > length(Disk)
        break
    end
    if isnan(Disk(Iter))
        Disk(Iter) = Disk(end);
        Disk(end) = [];
        while isnan(Disk(end))
            Disk(end) = [];
        end
    end
end

% Calculate checksum
Position = (0:1:length(Disk)-1)';
Checksum = sum(Position.*Disk,'all');
fprintf('%16.f',Checksum)