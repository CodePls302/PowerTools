function L = lineL(Deq, Ds, type)
%LINEL  Series inductance per meter of an overhead line.
%
%   Usage:   L = lineL(Deq, Ds)              % 3-phase, per phase (transposed: Deq = gmd(Dab,Dbc,Dca))
%            L = lineL(D, Ds, '1ph')         % single-phase two-wire line, total loop inductance
%   Inputs:  Deq - spacing / geometric mean distance (m)   Ds - GMR of the conductor/bundle (m)
%            (solid wire: Ds = gmrSolid(r) = r e^-1/4)
%   Output:  L (H/m) = (mu0/2pi) ln(Deq/Ds)  per phase;  '1ph': (mu0/pi) ln(D/Ds)
%   Slides:  L8 sl.53-63
%   Example: L = lineL(gmd(4,4,8), gmrSolid(0.012))
%   See also: lineC, gmd, gmrSolid, gmrBundle, abcdLine
  if nargin < 3, type = '3ph'; end
  L = 4*pi*1e-7/(2*pi)*log(Deq/Ds);
  if strcmpi(type, '1ph'), L = 2*L; end
end
