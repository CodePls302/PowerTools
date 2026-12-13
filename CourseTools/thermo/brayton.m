function eta = brayton(rp, gam)
%BRAYTON  Ideal Brayton-cycle (gas turbine) efficiency.
%
%   Usage:   eta = brayton(rp)          % gamma = 1.4
%            eta = brayton(rp, gamma)
%   Inputs:  rp - pressure ratio P2/P1   gamma - Cp/Cv
%   Output:  eta = 1 - 1/rp^((gamma - 1)/gamma)
%   Slides:  L1 sl.29
%   Example: eta = brayton(15)
%   See also: otto, rankine, carnot
  if nargin < 2, gam = 1.4; end
  eta = 1 - 1./rp.^((gam - 1)/gam);
end
