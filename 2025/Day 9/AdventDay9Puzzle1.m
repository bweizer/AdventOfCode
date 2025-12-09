clear; close all;

filename = "Day9Input.txt";
input = str2double(split(readlines(filename),","));

TileTable = table(input(:,1),input(:,2),'VariableNames',["x","y"]);

IDVec = 1:height(TileTable);

PairTable = CreatePairings(IDVec);
AreaVec = zeros(height(PairTable),1);

for PairIdx = 1:height(PairTable)
    IDs = PairTable{PairIdx, :};
    Coord1 = TileTable{IDs(1),:};
    Coord2 = TileTable{IDs(2),:};
    PairArea = CalcArea(Coord1, Coord2);
    AreaVec(PairIdx) = PairArea;
end

PairTable.Area = AreaVec;

AnsMaxArea = max(AreaVec);


function PairTable = CreatePairings(IDVec)
NumCombs = nchoosek(length(IDVec), 2);
FirstNumVec = zeros(NumCombs, 1);
SecNumVec = zeros(NumCombs, 1);
VecIdx = 1;
for FirstNum = 1:length(IDVec)-1
    for SecNum = FirstNum+1 : length(IDVec)
        FirstNumVec(VecIdx) = FirstNum;
        SecNumVec(VecIdx) = SecNum;
        VecIdx = VecIdx + 1;
    end
end
PairTable = table(FirstNumVec, SecNumVec, 'VariableNames',["Box1","Box2"]);
end

function RectArea = CalcArea(Coord1, Coord2)
    RectSize = abs(Coord1 - Coord2) + [1,1];
    RectArea = prod(RectSize);
end