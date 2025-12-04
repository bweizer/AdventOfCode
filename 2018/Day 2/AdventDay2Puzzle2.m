clear; clc; close all;

input = readlines("Day2Input.txt");

PairFound = false;
for firstIDIter = 1:1:length(input)-1
    firstID = input(firstIDIter);
    for secondIDIter = firstIDIter+1:1:length(input)
        secondID = input(secondIDIter);
        for letterIter = 1:1:strlength(firstID)
            firstLessOne = removeLetter(firstID, letterIter);
            secondLessOne = removeLetter(secondID, letterIter);
            if strcmp(firstLessOne, secondLessOne)
                PairFound = true;
            end
            if PairFound
                break
            end
        end
        if PairFound
            break
        end
    end
    if PairFound
        break
    end
end

function IDLessOne = removeLetter(IDIn, Idx)
    if Idx > 1
        early = extractBefore(IDIn, Idx);
    else
        early = "";
    end

    if Idx < strlength(IDIn)
        late = extractAfter(IDIn, Idx);
    else
        late = "";
    end

    IDLessOne = strip(join([early, late]));
end