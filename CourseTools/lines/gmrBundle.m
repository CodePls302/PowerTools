function R = gmrBundle(rEach, d)
%GMRBUNDLE  Equivalent radius (GMR) of a bundle of identical sub-conductors.
%
%   Usage:   R = gmrBundle(rEach, d)
%   Inputs:  rEach - GMR (for L) or radius (for C) of one sub-conductor
%            d     - vector of distances from ONE sub-conductor to each of the others
%                    (symmetric bundle: 2 wires [s], 3 wires [s s], 4 wires [s s sqrt(2)*s])
%   Output:  R = (rEach * prod(d))^(1/n),  n = numel(d) + 1
%   Slides:  L8 sl.59-62
%   Example: R = gmrBundle(gmrSolid(0.015), [0.4 0.4 0.4*sqrt(2)])   % 4-wire bundle, 40 cm side
%   See also: gmrSolid, gmd, lineL, lineC
  n = numel(d) + 1;
  R = (rEach*prod(d))^(1/n);
end
