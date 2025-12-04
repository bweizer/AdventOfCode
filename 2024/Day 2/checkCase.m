function caseSafe = checkCase(report)
% Checks if a case is safe or not
%
% INPUTS
%   report: [vector double] a report consisting of multiple levels

caseSafe = 1;
differences = diff(report);


% Tests for strict increasing or strict decreasing
if ~(all(differences>=0) || all(differences<=0))
    caseSafe = 0;
end

% Test for difference between 1 and 3
numBetween = all((abs(differences) >= 1)) && all((abs(differences) <= 3));
if numBetween == 0
    caseSafe = 0;
end


end