function Zr = referZ(Z, a, toSide)
%REFERZ  Refer an impedance across an ideal transformer (a = N1/N2).
%
%   Usage:   Zp = referZ(Zs, a, 'toPrimary')     % secondary -> primary:  a^2 * Z
%            Zs = referZ(Zp, a, 'toSecondary')   % primary -> secondary:  Z / a^2
%   Inputs:  Z - impedance (complex, arrays ok)   a - turns ratio N1/N2   toSide - see above
%   Output:  Zr - referred impedance
%   Slides:  L4 sl.38-39, 52
%   Example: Zp = referZ(8+6j, 10, 'toPrimary')   % = 800 + 600j
%   See also: xfmrSolve, abcdXfmr
  if strncmpi(toSide, 'toP', 3) || strcmpi(toSide, 'p')
    Zr = a^2*Z;
  else
    Zr = Z/a^2;
  end
end
