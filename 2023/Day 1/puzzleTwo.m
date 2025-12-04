clear; clc; close all;
tic;
input = readlines("puzzleOneInput.txt");
% input = "six1mpffbnbnnlxthree";
result = 0;

for i = 1:1:length(input)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    line = convertStringsToChars(input(i));
    % line = convertStringsToChars(input);
    for iter = 1:1:length(line)
        k = line(iter);

        try
            if k == 'o'
                if strcat(k, line(iter+1), line(iter+2)) == "one"
                    fnum = '1';
                    break
                end
            elseif k == 't'
                if strcat(k, line(iter+1), line(iter+2)) == "two"
                    fnum = '2';
                    break
                elseif strcat(k, line(iter+1), line(iter+2), line(iter+3), line(iter+4)) == "three"
                    fnum = '3';
                    break
                end
            elseif k == 'f'
                if strcat(k, line(iter+1), line(iter+2), line(iter+3)) == "four"
                    fnum = '4';
                    break
                elseif strcat(k, line(iter+1), line(iter+2), line(iter+3)) == "five"
                    fnum = '5';
                    break
                end
            elseif k == 's'
                if strcat(k, line(iter+1), line(iter+2)) == "six"
                    fnum = '6';
                    break
                elseif strcat(k, line(iter+1), line(iter+2), line(iter+3), line(iter+4)) == "seven"
                    fnum = '7';
                    break
                end
            elseif k == 'e'
                if strcat(k, line(iter+1), line(iter+2), line(iter+3), line(iter+4)) == "eight"
                    fnum = '8';
                    break
                end
            elseif k == 'n'
                if strcat(k, line(iter+1), line(iter+2), line(iter+3)) == "nine"
                    fnum = '9';
                    break
                end
            end
        end

        if isempty(str2num(k)) == 0
            if isreal(str2num(k))
                fnum = k;
                break
            end
        end
    end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    for iter = length(line):-1:1
        k = line(iter);
        try
            if k == 'o'
                if strcat(k, line(iter+1), line(iter+2)) == "one"
                    lnum = '1';
                    break
                end
            elseif k == 't'
                if strcat(k, line(iter+1), line(iter+2)) == "two"
                    lnum = '2';
                    break
                elseif strcat(k, line(iter+1), line(iter+2), line(iter+3), line(iter+4)) == "three"
                    lnum = '3';
                    break
                end
            elseif k == 'f'
                if strcat(k, line(iter+1), line(iter+2), line(iter+3)) == "four"
                    lnum = '4';
                    break
                elseif strcat(k, line(iter+1), line(iter+2), line(iter+3)) == "five"
                    lnum = '5';
                    break
                end
            elseif k == 's'
                if strcat(k, line(iter+1), line(iter+2)) == "six"
                    lnum = '6';
                    break
                elseif strcat(k, line(iter+1), line(iter+2), line(iter+3), line(iter+4)) == "seven"
                    lnum = '7';
                    break
                end
            elseif k == 'e'
                if strcat(k, line(iter+1), line(iter+2), line(iter+3), line(iter+4)) == "eight"
                    lnum = '8';
                    break
                end
            elseif k == 'n'
                if strcat(k, line(iter+1), line(iter+2), line(iter+3)) == "nine"
                    lnum = '9';
                    break
                end
            end
        end

        if isempty(str2num(k)) == 0
            if isreal(str2num(k))
                lnum = k;
                break
            end
        end
    end
    % fnum
    % lnum
    intResult = str2num(strcat(fnum, lnum));
    line
    intResult
    result = result + intResult;
    clear intResult; clear fnum; clear lnum;


end
toc;