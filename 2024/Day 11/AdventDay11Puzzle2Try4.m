clear; clearAllMemoizedCaches; clc; close all;

input = readmatrix("Day11Input.txt");


% Blink25Memo = memoize(@Blink25);
% Blink25Memo.CacheSize = 1e8;

RunningTotal = 0;

tic;

% for StoneID1 = 1:length(input)
for StoneID1 = 1
    disp("Processing Stone " + StoneID1)
    SecondLayer = Blink25Memo(input(StoneID1));
    
    for StoneID2 = 1:length(SecondLayer)
        ThirdLayer = Blink25Memo(SecondLayer(StoneID2));

        for StoneID3 = 1:length(ThirdLayer)
            FourthLayer = Blink25Memo(ThirdLayer(StoneID3));
            RunningTotal = RunningTotal + length(FourthLayer);
        end
    end

end

toc

function AfterBlink = Blink25Memo(BeforeBlink)
    persistent MemoDict
    if isempty(MemoDict)
        MemoDict = dictionary();
    end
    if numEntries(MemoDict) == 0
        AfterBlink = Blink25(BeforeBlink);
        MemoDict = insert(MemoDict, BeforeBlink, {AfterBlink});
    elseif  isKey(MemoDict, BeforeBlink)
        AfterBlink = cell2mat(lookup(MemoDict, BeforeBlink));
    else
        AfterBlink = Blink25(BeforeBlink);
        MemoDict = insert(MemoDict, BeforeBlink, {AfterBlink});
    end
end

function NewStoneOrder = Blink25(BeforeBlink)

for BlinkIdx = 1:1:25
    
    Rule1Idx = BeforeBlink == 0;
    Rule2Idx = rem(floor(log10(BeforeBlink))+1,2) == 0;
    Rule3Idx = logical(ones(length(BeforeBlink),1) - Rule1Idx - Rule2Idx);

    AfterBlink = BeforeBlink;
    AfterBlink(Rule1Idx) = 1;
    AfterBlink(Rule3Idx) = AfterBlink(Rule3Idx).*2024;
    
    AfterBlink2Size = sum(Rule1Idx) + sum(Rule2Idx).*2 + sum(Rule3Idx);
    AfterBlink2 = zeros(AfterBlink2Size, 1);
    % Stone2ID = 1;

    AfterBlink3 = NaN(length(AfterBlink), 2);
    AfterBlink3(:,1) = AfterBlink;

    % Stone2IDList = zeros(length(AfterBlink), 1);
    % for StoneID = 1:length(AfterBlink)
    %     if StoneID == 1
    %         Stone2IDList(StoneID) = 1;
    %     else
    %         Stone2IDList(StoneID) = sum(Rule1Idx(1:StoneID-1)) + sum(Rule2Idx(1:StoneID-1)).*2 + sum(Rule3Idx(1:StoneID-1)) +1;
    %     end
    % end

    parfor StoneID = 1:length(AfterBlink)
        % Stone2ID = Stone2IDList(StoneID);


        if Rule2Idx(StoneID)
            OldStoneNum = AfterBlink(StoneID);
            NumDigs = numel(num2str(OldStoneNum));
            OldStoneAsStr = num2str(OldStoneNum);
            FirstStone = str2double(OldStoneAsStr(1:(NumDigs/2)));
            SecondStone = str2double(OldStoneAsStr((NumDigs/2+1):end));
            AfterBlink3(StoneID, :) = [FirstStone, SecondStone];
            % AfterBlink3(StoneID, 2) = SecondStone;
            % Indexer = Stone2IDList(StoneID:(StoneID+1));
            % AfterBlink2(Indexer) = [FirstStone; SecondStone];
            % AfterBlink2(Stone2ID:Stone2ID+1) = [FirstStone; SecondStone];
            % Stone2ID = Stone2ID + 1;
            
        else
            % AfterBlink2(Stone2ID) = AfterBlink(StoneID);
        end
        % Stone2ID = Stone2ID + 1;
    end

    Stone2ID = 1;
    for StoneID = 1:length(AfterBlink)
        AfterBlink2(Stone2ID) = AfterBlink3(StoneID, 1);
        if ~isnan(AfterBlink3(StoneID,2))
            AfterBlink2(Stone2ID+1) = AfterBlink3(StoneID,2);
            Stone2ID = Stone2ID + 1;
        end
        Stone2ID = Stone2ID + 1;
    end

    % for StoneID = 1:1:length(BeforeBlink)
    %     OldStoneNum = BeforeBlink(StoneID);
    %     if OldStoneNum == 0
    %         NewStoneNum = 1;
    %     elseif rem(numel(num2str(OldStoneNum)), 2) == 0
    %         NumDigs = numel(num2str(OldStoneNum));
    %         OldStoneAsStr = num2str(OldStoneNum);
    %         FirstStone = str2double(OldStoneAsStr(1:(NumDigs/2)));
    %         SecondStone = str2double(OldStoneAsStr((NumDigs/2+1):end));
    %         NewStoneNum = [FirstStone; SecondStone];
    %     else
    %         NewStoneNum = OldStoneNum * 2024;
    %     end
    %     AfterBlink = [AfterBlink; NewStoneNum];
    % end
    BeforeBlink = AfterBlink2;
end

NewStoneOrder = AfterBlink2;

end