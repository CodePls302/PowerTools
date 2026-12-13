function varargout = windingFactor(S, P, m, cpSlots, h)
%WINDINGFACTOR  Pitch, distribution and winding factors of a distributed stator winding.
%
%   Usage:   r = windingFactor(S, P, m)                  % full pitch
%            r = windingFactor(S, P, m, cpSlots)         % coil pitch in slots
%            r = windingFactor(S, P, m, cpSlots, h)      % harmonic h (1, 3, 5, 7, ...)
%   Inputs:  S - number of slots   P - number of poles   m - number of phases
%            cpSlots - coil pitch in slots (default = pole pitch S/P)   h - harmonic order (default 1)
%   Output:  struct r: q (slots per pole per phase), gamma_e (slot pitch, electrical deg),
%            polePitch (slots), rho_e (coil pitch, electrical deg), kp, kd, kw = kp*kd
%   Formula: gamma_e = (P/2) 360/S,  rho_e = cpSlots*gamma_e,
%            kp = sin(h rho_e/2),  kd = sin(h q gamma_e/2)/(q sin(h gamma_e/2))
%   Slides:  L6 sl.21-28
%   Example: r = windingFactor(48, 4, 3, 10)       % 10/12 short pitch
%   See also: slotTable, mmfField
  if nargin < 5, h = 1; end
  r.polePitch = S/P;
  if nargin < 4 || isempty(cpSlots), cpSlots = r.polePitch; end
  r.q = S/(P*m);
  r.gamma_e = (P/2)*360/S;
  r.rho_e = cpSlots*r.gamma_e;
  r.kp = sin(h*r.rho_e/2*pi/180);
  g = r.gamma_e*pi/180;
  r.kd = sin(h*r.q*g/2)/(r.q*sin(h*g/2));
  r.kw = r.kp*r.kd;
  if nargout, varargout{1} = r; else, pr(r, 'winding'); end
end
