clear; clc; close all;

input = readlines("Day2Input.txt");

numSafe = 0;

for i = 1:1:1000
    input2 = textscan(input(i),'%f','Delimiter',' ');
    numArray = input2{1}';
    
    safeCase = checkCase(numArray);

    if safeCase == 1
        numSafe = numSafe + 1;
    end

    if safeCase == 0
        removalSafe = 0;
        for removalIdx = 1:1:length(numArray)
            % Test report removing each level one by one
            croppedArray = numArray;
            croppedArray(removalIdx) = [];

            removalCaseSafe = checkCase(croppedArray);

            if removalCaseSafe == 1
                removalSafe = 1;
            end
        end

        if removalSafe == 1
            numSafe = numSafe + 1;
        end

    end
end