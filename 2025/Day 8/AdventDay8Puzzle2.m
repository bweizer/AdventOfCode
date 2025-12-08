clear; close all;

filename = "Day8Input.txt";
input = str2double(split(readlines(filename),','));
NumBoxes = size(input);
NumBoxes = NumBoxes(1);

IDVec = 1:1:NumBoxes;
BoxPairs = CreatePairings(IDVec);
if contains(filename,"Test")
    NumConnections = 10;
    DistanceVec = zeros(height(BoxPairs), 1);
    for PairIdx = 1:height(BoxPairs)
        IDPair = BoxPairs{PairIdx, 1:2};
        Vec1 = input(IDPair(1), :);
        Vec2 = input(IDPair(2), :);
        DistanceVec(PairIdx) = norm(Vec2 - Vec1);
    end
else
    NumConnections = 1000;
    load("Day1Workspace.mat","DistanceVec")
end



BoxPairs.Distance = DistanceVec;
BoxPairs = sortrows(BoxPairs, "Distance");

Circuits = {BoxPairs{1,1:2}};

% Make Connections
RowIdx = 1;
while length(Circuits{1}) ~= NumBoxes
    RowIdx = RowIdx + 1;
    IDPair = BoxPairs{RowIdx, 1:2};
    OldCircuit = false;
    for CircuitIdx = 1:length(Circuits)
        CircuitDouble = Circuits{CircuitIdx};
        if all(ismember(IDPair, CircuitDouble))
            OldCircuit = true;
        elseif any(ismember(IDPair, CircuitDouble))
            NewCircuit = unique([CircuitDouble, IDPair]);
            Circuits(CircuitIdx) = {NewCircuit};
            OldCircuit = true;
        end
    end
    if ~OldCircuit
        Circuits = [Circuits; {IDPair}];
    end
    if length(Circuits) > 1
        Circuits = ConsolidateCircuits(Circuits);
    end
end

Box1Coord = input(IDPair(1), :);
Box2Coord = input(IDPair(2), :);
AnsFinalProd = Box1Coord(1) * Box2Coord(1);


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

function NewCircuits = ConsolidateCircuits(Circuits)
NewCircuits = Circuits;
for FirstCirIdx = 1:length(NewCircuits)-1
    for SecCirIdx = FirstCirIdx+1:length(NewCircuits)
        FirstCirc = NewCircuits{FirstCirIdx};
        SecCirc = NewCircuits{SecCirIdx};
        if any(ismember(FirstCirc, SecCirc))
            NewCirc = unique([FirstCirc, SecCirc]);
            NewCircuits(FirstCirIdx) = {NewCirc};
            NewCircuits(SecCirIdx) = {[]};
            % SecCirIdx = SecCirIdx - 1;
        end
    end
end

NewCircuits(cellfun(@isempty,NewCircuits)) = [];

end