function PD = braidToPD(braidWord, numStrands)
% Converts a braid word on numStrands strands into an N x 4 PD matrix.
% braidWord:  1D vector of signed generator indices 
% numStrands: integer number of strands m (generators satisfy 1 <= |g| <= m - 1)

N = length(braidWord);

% Base case: empty braid word (0 crossings)
if N == 0
    PD = [];
    return;
end

PD = zeros(N, 4);
strandEdges = 1:numStrands;   % Active edge label currently at the bottom of each strand
nextLabel = numStrands + 1;   % Next unused edge integer to assign after a crossing

for k = 1:N
    g = braidWord(k); %The generator for index k
    i = abs(g); %Takes the absolute value of the generator to know which strands cross
    edgeLeft = strandEdges(i);
    edgeRight = strandEdges(i+1);
    newLeft = nextLabel;
    newRight = nextLabel + 1;
    nextLabel = nextLabel + 2; %previous lines assign the sections of strands to 
                               %edges we will add to PD, then shift the index.

    %The following lines populate row PD(k, :) in counter-clockwise order starting from the incoming under-strand:
    if g>0
        PD(k, :) = [edgeLeft, newLeft, newRight, edgeRight];
    else
        PD(k, :) = [edgeRight, edgeLeft, newLeft, newRight];
    end
    strandEdges(i) = newLeft;
    strandEdges(i + 1) = newRight;
end

%This loop relabels the end of each stand to "glue" the ends together
for s = 1:numStrands
    PD(PD == strandEdges(s)) = s;
end

% Relabel the edges from 1 to 2*N
[~, ~, idx] = unique(PD);
PD = reshape(idx, size(PD));

end