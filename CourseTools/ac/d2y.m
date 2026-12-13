function [Za, Zb, Zc] = d2y(Zab, Zbc, Zca)
%D2Y  Delta -> Y impedance transformation.
%
%   Usage:   [Za, Zb, Zc] = d2y(Zab, Zbc, Zca)
%            Zy = d2y(Zd)                         % balanced: returns Zd/3
%   Inputs:  delta branch impedances between terminals a-b, b-c, c-a
%   Outputs: Y impedances from each terminal to the star point
%   Formula: Za = Zab Zca/(Zab+Zbc+Zca), Zb = Zab Zbc/(sum), Zc = Zbc Zca/(sum)
%   Slides:  L3 sl.20, 55-59
%   Example: [Za,Zb,Zc] = d2y(30, 30j, 30)
%   See also: y2d, par
  if nargin == 1, Za = Zab/3; Zb = Za; Zc = Za; return; end
  s = Zab + Zbc + Zca;
  Za = Zab*Zca/s; Zb = Zab*Zbc/s; Zc = Zbc*Zca/s;
end
