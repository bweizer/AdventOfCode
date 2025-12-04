clear; clc; close all;

input = readlines("Day8Input.txt");
NumInput = double(char(input));
NumInput(NumInput == 46) = 0;
Antinodes = zeros(size(NumInput));

ListAnts = unique(NumInput);

for AntIdx = 2:1:length(ListAnts)

    [row, col] = find(NumInput == ListAnts(AntIdx));
    
    for Ant1Idx = 1:1:length(row)-1
        for Ant2Idx = Ant1Idx+1:1:length(row)
            PairRows = [row(Ant1Idx); row(Ant2Idx)];
            PairCols = [col(Ant1Idx); col(Ant2Idx)];

            LinFcn = polyfit(PairCols, PairRows, 1);

            NodeCols = [PairCols(1) - abs(diff(PairCols));
                    PairCols(2) + abs(diff(PairCols))];
            NodeRows = polyval(LinFcn, NodeCols);
            NodeRows = round(NodeRows, 0);

            if NodeRows(1) < 1 || NodeRows(1) > length(Antinodes) ||...
                    NodeCols(1) < 1 || NodeCols(1) > length(Antinodes)
            else
                Antinodes(NodeRows(1), NodeCols(1)) = 1;
            end

            if NodeRows(2) < 1 || NodeRows(2) > length(Antinodes) ||...
                    NodeCols(2) < 1 || NodeCols(2) > length(Antinodes)
            else
                Antinodes(NodeRows(2), NodeCols(2)) = 1;
            end


        end
    end

end

sum(Antinodes, 'all')