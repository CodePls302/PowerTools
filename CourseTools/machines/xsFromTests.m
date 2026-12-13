function varargout = xsFromTests(Voc, Isc, R)
%XSFROMTESTS  Synchronous reactance from open-circuit and short-circuit test data.
%
%   Usage:   r = xsFromTests(Voc, Isc)       or   r = xsFromTests(Voc, Isc, R)
%   Inputs:  Voc - open-circuit PHASE voltage at a given field current (divide a line value by sqrt(3))
%            Isc - short-circuit current at the SAME field current
%            R   - armature resistance (default 0)
%   Output:  struct r: Zs = Voc/Isc, Xs = sqrt(Zs^2 - R^2), Ls = Xs/w (needs f: compute yourself)
%   Notes:   Use points on the linear (air-gap) part of the OCC for the unsaturated value,
%            and rated voltage for the saturated value.
%   Slides:  L7 sl.35-46
%   Example: r = xsFromTests(7967, 600, 0.4)
%   See also: slipTest, sgSolve
  if nargin < 3, R = 0; end
  r.Zs = Voc/Isc;
  r.Xs = sqrt(r.Zs^2 - R^2);
  if nargout, varargout{1} = r; else, pr(r, 'Xs'); end
end
