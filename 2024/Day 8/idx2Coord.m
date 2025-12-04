function [row, col] = idx2Coord(idx, gridSize)
    row = mod(idx,gridSize);
    col = ceil(idx./gridSize);
end