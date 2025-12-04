function charVector = String2CharVec(stringIn)
    a = split(stringIn,"");
    a(1) = [];
    a(end) = [];
    charVector = char(a);
end