function [M, Z0, gam] = abcdLine(R, L, C, G, len, f)
%ABCDLINE  Exact (long-line) ABCD matrix from per-length R, L, C, G.
%
%   Usage:   [M, Z0, gam] = abcdLine(R, L, C, G, len, f)
%   Inputs:  R (ohm/m), L (H/m), C (F/m), G (S/m) per unit length; len (m); f (Hz)
%            (any consistent length unit works, e.g. all per km with len in km)
%   Outputs: M   = [cosh(gl), Z0 sinh(gl); sinh(gl)/Z0, cosh(gl)]
%            Z0  = sqrt((R + jwL)/(G + jwC))  characteristic impedance
%            gam = sqrt((R + jwL)(G + jwC))   propagation constant (alpha + j beta)
%   Slides:  L8 sl.5-10, 73-76;  L11 sl.5
%   Example: [M, Z0] = abcdLine(0.03e-3, 1e-6, 11e-12, 0, 100e3, 60)
%   See also: abcdLineZY, lineGamma, abcdPi, zin
  w = 2*pi*f;
  z = R + 1j*w*L; y = G + 1j*w*C;
  [M, Z0, gam] = abcdLineZY(z, y, len);
end
