clear; clc; close all;

DiskMap = split(readlines("Day9Input.txt"),"");
DiskMap(1) = []; DiskMap(end) = [];
DiskMap = str2double(DiskMap);


ExpandedDisk = formatDisk(DiskMap);
Disk = ExpandedDisk;

FileSpaceOG = DiskMap(1:2:length(DiskMap));
FileSpace = FileSpaceOG;
FreeSpace = DiskMap(2:2:length(DiskMap));

for FileID = length(FileSpace)-1:-1:0
    FileSize = FileSpaceOG(FileID+1);

    for FreePointer = 1:1:FileID
        FreeSize = FreeSpace(FreePointer);

        if FreeSize >= FileSize
            pointer = sum(DiskMap(1:(2*FreePointer-1))) + 1;
            Disk(pointer:(pointer+FileSize-1)) = ones(FileSize,1).*FileID;
            FreeSpace(FreePointer) = FreeSpace(FreePointer) - FileSize;
            
            pointer2 = sum(DiskMap(1:(2*FileID))) + 1;
            Disk(pointer2:(pointer2+FileSize-1)) = NaN;
            FileSpace(FreePointer) = FileSpace(FreePointer) + FileSize;

            DiskMap(1:2:length(DiskMap)) = FileSpace;
            DiskMap(2:2:length(DiskMap)) = FreeSpace;
            break
        end
    end

end

% Calculate checksum
Position = (0:1:length(Disk)-1)';
Disk(isnan(Disk)) = 0;
Checksum = sum(Position.*Disk,'all');
fprintf('%16.f',Checksum)


function Disk = formatDisk(DiskMap)
Disk = zeros(sum(DiskMap), 1);
pointer = 1;

for Iter = 1:1:length(DiskMap)
    if rem(Iter,2) == 1
        ID = (Iter-1)./2';
        dataBlock = ones(DiskMap(Iter),1).*ID;
        Disk(pointer:(pointer+length(dataBlock)-1)) = dataBlock;
        pointer = pointer + length(dataBlock);
    else
        freeBlock = NaN(DiskMap(Iter),1);
        Disk(pointer:(pointer+length(freeBlock)-1)) = freeBlock;
        pointer = pointer + length(freeBlock);
    end
end

end