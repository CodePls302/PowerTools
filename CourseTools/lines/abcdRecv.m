function [V2, I2] = abcdRecv(M, V1, I1)
%ABCDRECV  Output (receiving-end) voltage and current from input values: [V2; I2] = M \ [V1; I1].
%
%   Usage:   [V2, I2] = abcdRecv(M, V1, I1)
%   Notes:   Use it to step through a cascade block by block, from the source toward the load.
%   Slides:  L8 sl.10-11, 23
%   Example: [V2, I2] = abcdRecv(abcdSeries(5j), 120, 10)
%   See also: abcdSend, zin
  x = M \ [V1; I1];
  V2 = x(1); I2 = x(2);
end
