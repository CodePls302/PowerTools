function [M, Z0, gam] = abcdLineZY(z, y, len)
%ABCDLINEZY  Exact line ABCD from per-length series impedance z and shunt admittance y.
%
%   Usage:   [M, Z0, gam] = abcdLineZY(z, y, len)
%   Inputs:  z = R + jwL (ohm/length), y = G + jwC (S/length), len (same length unit)
%            Lossless line given by Z0 and electrical length: use z = j*beta*Z0, y = j*beta/Z0
%   Outputs: M, Z0 = sqrt(z/y), gam = sqrt(z y)   (see abcdLine)
%   Slides:  L8 sl.10, 73
%   Example: beta = 2*pi/5000e3;  M = abcdLineZY(1j*beta*400, 1j*beta/400, 500e3)  % 0.1 lambda lossless
%   See also: abcdLine, lineGamma
  Z0 = sqrt(z/y);
  gam = sqrt(z*y);
  M = [cosh(gam*len), Z0*sinh(gam*len); sinh(gam*len)/Z0, cosh(gam*len)];
end
