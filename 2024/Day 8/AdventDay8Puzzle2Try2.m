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

            NodeColsLeft = PairCols(1):(-abs(diff(PairCols))):1;
            NodeColsRight = PairCols(2):abs(diff(PairCols)):length(input);
            NodeCols = [NodeColsLeft'; NodeColsRight'];
            
            NodeRows = polyval(LinFcn, NodeCols);
            NodeRows = round(NodeRows, 0);

            for NodeIdx = 1:1:length(NodeRows)

                if NodeRows(NodeIdx) > 0 && NodeRows(NodeIdx) <= length(input)
                    Antinodes(NodeRows(NodeIdx), NodeCols(NodeIdx)) = 1;
                end

            end


        end
    end

end

sum(Antinodes, 'all')