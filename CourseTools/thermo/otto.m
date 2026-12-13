function eta = otto(r, gam)
%OTTO  Ideal Otto-cycle (gasoline engine) efficiency.
%
%   Usage:   eta = otto(r)          % gamma = 1.4 (air)
%            eta = otto(r, gamma)
%   Inputs:  r - compression ratio V1/V2   gamma - Cp/Cv
%   Output:  eta = 1 - 1/r^(gamma - 1)
%   Slides:  L1 sl.13-16
%   Example: eta = otto(8)            % 0.565
%   See also: carnot, brayton
  if nargin < 2, gam = 1.4; end
  eta = 1 - 1./r.^(gam - 1);
end
