function R = rAcStrand(a, rho, f, N)
%RACSTRAND  AC resistance per meter of ONE strand of a wire split into N strands (skin effect).
%
%   Usage:   R = rAcStrand(a, rho, f, N)        % N = 1 -> solid wire
%   Inputs:  a - radius of the solid wire (m)   rho - resistivity (ohm m)   f - Hz
%            N - number of strands (each of radius a/sqrt(N), same total copper area)
%   Output:  R - ohm/m of one strand; the bundle of N parallel strands has R/N
%   Formula: delta = 1/sqrt(pi f mu0/rho),  x = a/(delta sqrt(N)),
%            R = mu0 f (x - e^-x sin x)/((x + e^-x cos x - 1)^2 + (x - e^-x sin x)^2)
%   Slides:  L8 sl.29-37, 74-75 (sl.75 example: 1 AWG, N = 10 -> 4.11588e-3 ohm/m)
%   Example: R = rAcStrand(3.665e-3, 1.68e-8, 60, 1)
%   See also: rTemp, lineL, lineC
  mu = 4*pi*1e-7;
  delta = 1/sqrt(pi*f*mu/rho);
  x = a/(delta*sqrt(N));
  num = x - exp(-x)*sin(x);
  den = (x + exp(-x)*cos(x) - 1)^2 + (x - exp(-x)*sin(x))^2;
  R = mu*f*num/den;
end
