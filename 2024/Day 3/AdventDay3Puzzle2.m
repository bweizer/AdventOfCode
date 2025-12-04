clear; clc; close all;

input = readlines("Day3Input.txt");
input = join(input);

mulPat = "mul(" + digitsPattern(1,3) + "," + digitsPattern(1,3) + ")";
doPat = "do()";
dontPat = "don't()";



boolEnable = true;
runningTotal = 0;

% for i = 1:1:length(input)-1
    newStr = extract(input, mulPat);
    newStr = erase(newStr, "mul(");
    newStr = erase(newStr, ")");
    newStr = split(newStr,',');
    numLists = str2double(newStr); clear newStr;
    numList = numLists(:,1).*numLists(:,2); clear numLists;
    
    mulIdx = strfind(input,mulPat);
    doIdx = strfind(input,doPat);
    dontIdx = strfind(input,dontPat);

    doIter = 1;
    dontIter = 1;

    for listIter = 1:1:length(numList)
        if mulIdx(listIter) > doIdx(doIter) && mulIdx(listIter) > dontIdx(dontIter)
            if doIdx(doIter) > dontIdx(dontIter)
                boolEnable = true;
            else
                boolEnable = false;
            end

            doIter = doIter + 1;
            dontIter = dontIter + 1;

            if doIter > length(doIdx)
                doIter = length(doIdx);
            end
            if dontIter > length(dontIdx)
                dontIter = length(dontIdx);
            end
        elseif mulIdx(listIter) > doIdx(doIter)
            boolEnable = true;
            doIter = doIter + 1;
            if doIter > length(doIdx)
                doIter = length(doIdx);
            end
        elseif mulIdx(listIter) > dontIdx(dontIter)
            boolEnable = false;
            dontIter = dontIter + 1;
            if dontIter > length(dontIdx)
                dontIter = length(dontIdx);
            end
        end

        if boolEnable == true
            runningTotal = runningTotal + numList(listIter);
        end
    end
% end