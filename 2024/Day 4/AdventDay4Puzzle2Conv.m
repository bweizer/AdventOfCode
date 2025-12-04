clear; clc; close all;
tic;
input = double(char(readlines("Day4Input.txt")));

BaseKern = [101, 0, 103;
            0, 107, 0; 
            101, 0, 103];
XMAS = char({'M.S','.A.','M.S'});

global SolVal;
SolVal = sum(BaseKern.*double(XMAS), 'all');

KernelLib = cell(4,1);
KernelLib(1) = {BaseKern};
KernelLib(2) = {rot90(BaseKern, 1)};
KernelLib(3) = {rot90(BaseKern, 2)};
KernelLib(4) = {rot90(BaseKern, 3)};

KernelCounts = zeros(length(KernelLib), 1);

for Iter = 1:1:length(KernelLib)
    LoopKern = KernelLib{Iter};
    KernelCounts(Iter) = GetOccur(input, LoopKern);
end

TotalCount = sum(KernelCounts)
toc

function nOccurs = GetOccur(Input, Kernel)

global SolVal;

ConvMat = conv2(Input, Kernel,'valid');
nOccurs = sum(ConvMat == SolVal, 'all');

end