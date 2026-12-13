function M = abcdT(Z1, Y, Z2)
%ABCDT  ABCD matrix of a T network: series Z1, shunt admittance Y, series Z2.
%
%   Usage:   M = abcdT(Z1, Y, Z2)
%   Output:  M = [1 + Z1 Y, Z1 + Z2 + Z1 Z2 Y; Y, 1 + Z2 Y]
%   Slides:  L8 sl.12-13
%   Example: M = abcdT(2 + 20j, 2e-4j, 2 + 20j)
%   See also: abcdPi
  M = abcdSeries(Z1)*abcdShunt(1/Y)*abcdSeries(Z2);
end
