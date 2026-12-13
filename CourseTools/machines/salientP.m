function varargout = salientP(E, V, Xd, Xq, delta_deg)
%SALIENTP  Power-angle curve of a salient-pole generator (R = 0), per phase.
%
%   Usage:   r = salientP(E, V, Xd, Xq, delta_deg)
%   Inputs:  E - |E|   V - |V|   Xd, Xq - direct/quadrature reactances   delta_deg (scalar or vector)
%   Output:  struct r: P (total), Pexc = (E V/Xd) sin d (excitation part),
%            Prel = (V^2/2)(1/Xq - 1/Xd) sin 2d (reluctance part), Q
%   Formula: Q = (E V/Xd) cos d - V^2 (cos^2 d/Xd + sin^2 d/Xq)
%   Notes:   Multiply by 3 for 3-phase. Use salientLimit for the maximum.
%   Slides:  L7 sl.78-83
%   Example: d = 0:180; r = salientP(180, 120, 24.5, 12.25, d); plot(d, 3*r.P)
%   See also: salientLimit, salientSolve, slipTest
  d = delta_deg*pi/180;
  r.Pexc = E*V/Xd*sin(d);
  r.Prel = V^2/2*(1/Xq - 1/Xd)*sin(2*d);
  r.P = r.Pexc + r.Prel;
  r.Q = E*V/Xd*cos(d) - V^2*(cos(d).^2/Xd + sin(d).^2/Xq);
  if nargout, varargout{1} = r; else, pr(r, 'salient'); end
end
