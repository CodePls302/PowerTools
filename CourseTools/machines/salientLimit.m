function varargout = salientLimit(E, V, Xd, Xq)
%SALIENTLIMIT  Static stability limit (max power) of a salient-pole generator.
%
%   Usage:   r = salientLimit(E, V, Xd, Xq)
%   Inputs:  E - |E|   V - |V|   Xd > Xq  (per phase)
%   Output:  struct r: dmax_deg (angle of max power, < 90 deg), Pmax (per phase),
%            Pmax3 (three-phase), r (helper ratio)
%   Formula: dP/dd = 0 -> cos d = (-r + sqrt(r^2 + 2))/2,  r = E Xq/(2 V (Xd - Xq))
%   Slides:  L7 sl.82-83
%   Example: r = salientLimit(180, 120, 24.5, 12.25)
%   See also: salientP
  r.r = E*Xq/(2*V*(Xd - Xq));
  d = acos((-r.r + sqrt(r.r^2 + 2))/2);
  r.dmax_deg = d*180/pi;
  q = salientP(E, V, Xd, Xq, r.dmax_deg);
  r.Pmax = q.P; r.Pmax3 = 3*q.P;
  if nargout, varargout{1} = r; else, pr(r, 'salientLimit'); end
end
