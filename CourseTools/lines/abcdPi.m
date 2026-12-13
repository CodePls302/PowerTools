function M = abcdPi(Y1, Z, Y2)
%ABCDPI  ABCD matrix of a pi network: shunt Y1, series Z, shunt Y2 (admittances).
%
%   Usage:   M = abcdPi(Y1, Z, Y2)
%            M = abcdPi(Ytot/2, Z, Ytot/2)       % nominal-pi (medium) line
%   Output:  M = [1 + Z Y2, Z; Y1 + Y2 + Y1 Y2 Z, 1 + Z Y1]
%   Slides:  L8 sl.12-13
%   Example: M = abcdPi(1j*1e-4, 5 + 40j, 1j*1e-4)
%   See also: abcdT, abcdSeries, abcdShunt
  M = abcdShunt(1/Y1)*abcdSeries(Z)*abcdShunt(1/Y2);
end
