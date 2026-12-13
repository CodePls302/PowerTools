function [A, al] = seqA()
%SEQA  Symmetrical-component matrix A (course convention) and alpha.
%
%   Usage:   [A, alpha] = seqA()
%   Output:  alpha = exp(-j 2 pi/3)  (course slides use a NEGATIVE angle, so b lags a)
%            A = [1 1 1; 1 alpha alpha^2; 1 alpha^2 alpha],   [Va; Vb; Vc] = A [V0; V+; V-]
%   Slides:  L10 sl.12-16
%   Example: [A, al] = seqA(); Vabc = A*[0; 100; 0]
%   See also: toSeq, fromSeq, fault
  al = exp(-1j*2*pi/3);
  A = [1 1 1; 1 al al^2; 1 al^2 al];
end
