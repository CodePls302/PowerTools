function Z = par(varargin)
%PAR  Parallel combination of impedances: Z = 1/(1/Z1 + 1/Z2 + ...).
%
%   Usage:   Z = par(Z1, Z2, ...)      or   Z = par([Z1 Z2 Z3])
%   Inputs:  any number of (complex) impedances, as separate arguments or one vector
%            (Inf = open circuit, which drops out)
%   Output:  Z - equivalent impedance
%   Example: Zeq = par(10, 5+5j)       % 10 ohm parallel with 5+j5 ohm
%   See also: y2d, d2y, zin
  z = [varargin{:}];
  Z = 1/sum(1./z(:));
end
