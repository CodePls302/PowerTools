function varargout = rankine(h1, h2, h3, h4)
%RANKINE  Rankine (steam) cycle efficiency from the four state enthalpies.
%
%   Usage:   r = rankine(h1, h2, h3, h4)        % any consistent unit (kJ/kg or Btu/lb)
%   Inputs:  h1 turbine inlet (superheated steam), h2 turbine exhaust,
%            h3 condenser outlet (liquid), h4 pump outlet (pressurized liquid)
%   Output:  struct r: Qin = h1 - h4, WT = h1 - h2, Qout = h2 - h3, WP = h4 - h3,
%            Wnet = WT - WP, eta = Wnet/Qin
%   Slides:  L1 sl.24-28
%   Example: r = rankine(3400, 2200, 190, 200)
%   See also: carnot, fuelRate
  r.Qin = h1 - h4; r.WT = h1 - h2; r.Qout = h2 - h3; r.WP = h4 - h3;
  r.Wnet = r.WT - r.WP;
  r.eta = r.Wnet/r.Qin;
  if nargout, varargout{1} = r; else, pr(r, 'rankine'); end
end
