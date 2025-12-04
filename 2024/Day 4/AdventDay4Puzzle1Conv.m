clear; clc; close all;
tic;
input = double(char(readlines("Day4Input.txt")));

BaseKern = [101, 103, 107, 109];

global SolVal;
SolVal = sum(flip([101, 103, 107, 109]).*double('XMAS'));

KernelLib = cell(8,1);
KernelLib(1) = {BaseKern};
KernelLib(2) = {flip(BaseKern)};
KernelLib(3) = {BaseKern'};
KernelLib(4) = {flip(BaseKern')};
KernelLib(5) = {diag(BaseKern)};
KernelLib(6) = {diag(flip(BaseKern))};
KernelLib(7) = {rot90(diag(BaseKern))};
KernelLib(8) = {rot90(diag(flip(BaseKern)))};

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