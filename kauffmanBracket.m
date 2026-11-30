function bracket = kauffmanBracket(PD)
syms A
%Function that outputs the Kauffman bracket as a vector of coefficients
%and the minimum power of A (as this is likely negative)
N = size(PD, 1);
loopTerms = sym(zeros(1, N + 1));
if N == 0
    bracket = sym(1);
    return
end
%The following comes straight from the Kauffman bracket formula, we are
%setting up the indexing for a future loop
for k = 0:N
    loopTerms(k + 1) = expand((-A^2 - A^(-2))^k);
end
bracket = sym(0);
for id = 0:(2^N-1)
    state = bitget(id, 1:N);
    b = sum(state);
    a = N - b;
    numLoops = countLoops(PD, state);
    bracket = bracket + (A^(a-b)*loopTerms(numLoops));
end
bracket = expand(bracket);