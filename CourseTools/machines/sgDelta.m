function d_deg = sgDelta(P, E, V, Xs, R)
%SGDELTA  Load angle needed to deliver per-phase power P (stable branch).
%
%   Usage:   d_deg = sgDelta(P, E, V, Xs)       or   d_deg = sgDelta(P, E, V, Xs, R)
%   Inputs:  P - per-phase power to the bus   E - |E|   V - |V| (bus at 0 deg)   Xs   R (default 0)
%   Output:  delta in degrees (NaN if P exceeds what this E can deliver)
%   Formula: P = (V/|Z|)(E cos(thz - delta) - V cos thz),  Z = R + jXs = |Z| e^{j thz}
%            -> delta = thz - acos((P|Z|/V + V cos thz)/E);   R = 0: delta = asin(P Xs/(E V))
%   Slides:  L7 sl.71-74, 115-119
%   Example: d = sgDelta(1.2, 1.2, 1, 0.5)     % 30 deg
%   See also: sgPower, sgVcurve
  if nargin < 5, R = 0; end
  Z = R + 1j*Xs; Zm = abs(Z); thz = angle(Z);
  c = (P*Zm/V + V*cos(thz))./E;
  d = thz - acos(c);
  d(abs(c) > 1) = NaN;
  d_deg = d*180/pi;
end
