function R = reluctance(l, A, mur)
%RELUCTANCE  Reluctance of a magnetic path segment:  R = l/(mu0*mur*A).
%
%   Usage:   R = reluctance(l, A, mur)        % mur defaults to 1 (air gap)
%   Inputs:  l   - mean path length (m)       A - cross-section area (m^2)
%            mur - relative permeability (1 for air; thousands for steel)
%   Output:  R - reluctance (A-turns/Wb). Arrays work element by element.
%   Notes:   Series segments add (sum), parallel segments combine with par().
%   Slides:  L4 sl.16-18, 21-24
%   Example: Rcore = reluctance(0.30, 4e-4, 2000); Rgap = reluctance(1e-3, 4e-4);
%            r = magCircuit(100, 2, Rcore + Rgap)
%   See also: magCircuit, par, pconst
  if nargin < 3, mur = 1; end
  R = l ./ (4*pi*1e-7 .* mur .* A);
end
