function R2 = rTemp(R1, t1, t2, T)
%RTEMP  Resistance (or resistivity) at a new temperature, linear model.
%
%   Usage:   R2 = rTemp(R1, t1, t2)           % copper, T = 234.5 C
%            R2 = rTemp(R1, t1, t2, T)        % other metal (aluminum ~ 228)
%   Inputs:  R1 - value at temperature t1 (C)   t2 - new temperature (C)
%            T  - magnitude of the zero-resistance intercept temperature (C), positive number
%   Output:  R2 = R1 (t2 + T)/(t1 + T)
%   Slides:  L8 sl.38
%   Example: R75 = rTemp(0.1, 20, 75)
%   See also: rAcStrand, pconst
  if nargin < 4, T = 234.5; end
  R2 = R1*(t2 + T)/(t1 + T);
end
