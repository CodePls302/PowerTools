function M = abcdSeries(Z)
%ABCDSERIES  ABCD matrix of a series impedance.
%
%   Usage:   M = abcdSeries(Z)
%   Output:  M = [1 Z; 0 1]
%   Slides:  L8 sl.12
%   Example: M = abcdSeries(1 + 50j)
%   See also: abcdShunt, abcdXfmr, abcdLine, abcdPi, abcdT, zin
  M = [1 Z; 0 1];
end
