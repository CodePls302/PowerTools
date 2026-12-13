function [Zab, Zbc, Zca] = y2d(Za, Zb, Zc)
%Y2D  Y -> Delta impedance transformation.
%
%   Usage:   [Zab, Zbc, Zca] = y2d(Za, Zb, Zc)
%            Zd = y2d(Zy)                         % balanced: returns 3*Zy
%   Inputs:  Y impedances from terminals a, b, c to the star point
%   Outputs: equivalent delta branch impedances
%   Formula: Zab = (ZaZb + ZbZc + ZcZa)/Zc, Zbc = (...)/Za, Zca = (...)/Zb
%   Slides:  L3 sl.20, 55-59
%   Example: [Zab,Zbc,Zca] = y2d(10, 10, 10+5j)
%   See also: d2y, par
  if nargin == 1, Zab = 3*Za; Zbc = Zab; Zca = Zab; return; end
  n = Za*Zb + Zb*Zc + Zc*Za;
  Zab = n/Zc; Zbc = n/Za; Zca = n/Zb;
end
