clear; clc; close all;

load("Blink46.mat");
Blink46 = BeforeBlink;

RunningTotal = 0;

for InputStoneIdx = 1:1:length(Blink46)
BeforeBlink = Blink46(InputStoneIdx);
for BlinkIdx = 1:1:29
    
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

RunningTotal = RunningTotal + length(AfterBlink2);
end