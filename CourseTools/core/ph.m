function z = ph(mag, deg)
%PH  Build a phasor (complex number) from a magnitude and an angle in degrees.
%
%   Usage:   z = ph(mag, deg)
%   Inputs:  mag - magnitude (scalar or array; course phasors are RMS)
%            deg - angle in DEGREES (same size as mag, or a scalar)
%   Output:  z   - complex number(s) mag*exp(j*deg*pi/180)
%   Example: V = ph(120, -30)          % 120 V at -30 deg = 103.92 - 60j
%            Vabc = ph(120, [0 -120 120])
%   See also: pr, abcSet, phasorPlot
  if nargin < 2, deg = 0; end
  z = mag .* exp(1j*deg*pi/180);
end
