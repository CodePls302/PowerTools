function Z = zin(M, ZL)
%ZIN  Input impedance of a 2-port (ABCD) terminated in a load ZL.
%
%   Usage:   Z = zin(M, ZL)          % ZL = Inf for an open-circuited output
%   Output:  Z = (A ZL + B)/(C ZL + D)   (open output: A/C)
%   Slides:  L8 sl.20-24, L11 sl.8
%   Example: Z = zin(abcdSeries(5j)*abcdShunt(20), Inf)
%   See also: abcdSend, abcdRecv, parallelCompX
  if isinf(ZL)
    Z = M(1,1)/M(2,1);
  else
    Z = (M(1,1)*ZL + M(1,2))./(M(2,1)*ZL + M(2,2));
  end
end
