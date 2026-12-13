function M = abcdShunt(Z)
%ABCDSHUNT  ABCD matrix of a shunt (parallel, to ground) element given its IMPEDANCE.
%
%   Usage:   M = abcdShunt(Z)            % shunt impedance Z (a load across the line)
%   Output:  M = [1 0; 1/Z 1]            (for an admittance Y use abcdShunt(1/Y))
%   Slides:  L8 sl.12
%   Example: M = abcdShunt(10 + 20j)
%   See also: abcdSeries, zin
  M = [1 0; 1/Z 1];
end
