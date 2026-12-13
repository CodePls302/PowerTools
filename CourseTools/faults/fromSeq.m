function Xabc = fromSeq(X012)
%FROMSEQ  Sequence components [X0; X+; X-] -> phase quantities [Xa; Xb; Xc] = A X012.
%
%   Usage:   Xabc = fromSeq(X012)
%   Slides:  L10 sl.13-16
%   Example: Iabc = fromSeq([0; 10; -10])        % LL-fault sequence currents -> phase currents
%   See also: toSeq, seqA, fault
  A = seqA();
  Xabc = A*X012(:);
end
