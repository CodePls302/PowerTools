function C = lineC(Deq, r, type, epsr)
%LINEC  Shunt capacitance per meter of an overhead line.
%
%   Usage:   C = lineC(Deq, r)                    % 3-phase, line-to-NEUTRAL per phase
%            C = lineC(D, r, '1ph')               % two-wire line, line-to-line
%            C = lineC(Deq, r, '3ph', epsr)       % other dielectric (epsr = relative permittivity)
%   Inputs:  Deq - spacing / GMD (m)   r - conductor radius (bundle: gmrBundle(r, d)) (m)
%   Output:  C (F/m) = 2 pi eps/ln(Deq/r) to neutral;  '1ph': pi eps/ln(D/r) line-to-line
%   Slides:  L8 sl.64-71
%   Example: C = lineC(gmd(4,4,8), 0.012)
%   See also: lineL, gmd, abcdLine
  if nargin < 3 || isempty(type), type = '3ph'; end
  if nargin < 4, epsr = 1; end
  e = epsr*8.85418e-12;
  C = 2*pi*e/log(Deq/r);
  if strcmpi(type, '1ph'), C = C/2; end
end
