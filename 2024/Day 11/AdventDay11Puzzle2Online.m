function out = AdventDay11Puzzle2Online()
input = readmatrix('Day11Input.txt');
out = 0;
dict = dictionary(double.empty, cell.empty);
key = [];

for k = 1:length(input)
   n = process(input(k));
   dict(input(k)) = {n};
   key = [key; input(k)];
end

for k = 1:length(input)
    disp(['Processing digit ' num2str(k) '/' num2str(length(input))])
    n = dict{input(k)};
    [n, ~, idx] = unique(n);
    c = accumarray(idx, 1);
    for i = 1:length(n)
        nn = n(i);   
        if sum(nn == key) ~= 0
            nn = dict{n(i)};
        else
            nn = process(nn);
            key = [key; n(i)];
            dict(n(i)) = {nn};
        end
        [nn, ~, idx] = unique(nn);
        cc = accumarray(idx, 1);
        for j = 1:length(nn)
            nnn = nn(j);
            if sum(nnn == key) ~= 0
                out = out + c(i)*cc(j)*length(dict{nn(j)});
            else
                nnn = process(nn(j));  
                dict(nn(j)) = {nnn};
                key = [key; nn(j)];
                out = out + c(i)*cc(j)*length(nnn);
            end
        end
    end
end

end

function n = process(n)
for k = 1:25
    n_new = [];
    for i = 1:length(n)
        nn = n(i);
        if nn == 0
            n_new = [n_new 1];
        else
            l = floor(log10(nn)) + 1;
            if mod(l, 2) == 1
                n_new = [n_new nn*2024];
            else
                q = floor(nn/(10^(l/2)));
                r = mod(nn, 10^(l/2));
                n_new = [n_new q r];
            end
        end
    end
    n = n_new;
end

end