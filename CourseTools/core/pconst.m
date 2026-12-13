function c = pconst()
%PCONST  Physical constants used in the course.
%
%   Usage:   c = pconst();   then c.mu0, c.eps0, ...
%   Output:  struct with
%              mu0  = 4*pi*1e-7 H/m        eps0 = 8.85418e-12 F/m
%              c    = 299792458 m/s        R    = 8.3145 J/(mol K)
%              rhoCu = 1.68e-8 ohm m (20 C, course L1 value)   rhoAl = 2.82e-8 ohm m
%              T0Cu = 234.5 C (copper temperature constant, L8 sl.38)
%              K0   = 273.15 (add to Celsius to get Kelvin)
%   Example: c = pconst(); L = c.mu0/(2*pi)*log(2/0.01)
%   See also: lineL, lineC, rTemp, reluctance
  c.mu0 = 4*pi*1e-7;
  c.eps0 = 8.85418e-12;
  c.c = 299792458;
  c.R = 8.3145;
  c.rhoCu = 1.68e-8;
  c.rhoAl = 2.82e-8;
  c.T0Cu = 234.5;
  c.K0 = 273.15;
end
