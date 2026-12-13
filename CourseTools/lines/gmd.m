function D = gmd(varargin)
%GMD  Geometric mean distance: the n-th root of the product of n distances.
%
%   Usage:   D = gmd(Dab, Dbc, Dca)      % transposed 3-phase line: (Dab Dbc Dca)^(1/3)
%            D = gmd([d1 d2 ... dn])     % any set of distances (bundle-to-bundle products)
%   Output:  D - geometric mean of the given distances
%   Slides:  L8 sl.61-63, 69-71
%   Example: Deq = gmd(5, 5, 10)
%   See also: gmrSolid, gmrBundle, lineL, lineC
  d = [varargin{:}];
  D = prod(d(:))^(1/numel(d));
end
