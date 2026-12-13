function X012 = toSeq(Xabc)
%TOSEQ  Phase quantities -> sequence components [X0; X+; X-] = A^-1 [Xa; Xb; Xc].
%
%   Usage:   X012 = toSeq(Xabc)
%   Input:   Xabc - 3-vector of phase phasors (voltages or currents)
%   Output:  3x1 [zero; positive; negative] sequence components of phase a
%   Formula: A^-1 = (1/3)[1 1 1; 1 alpha^2 alpha; 1 alpha alpha^2],  alpha = exp(-j 2 pi/3)
%   Slides:  L10 sl.13-18
%   Example: X012 = toSeq([100; ph(100,-110); ph(80,125)])
%   See also: fromSeq, seqA
  A = seqA();
  X012 = A \ Xabc(:);
end
