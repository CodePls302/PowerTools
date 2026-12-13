function b = puBase(Sbase, Vbase, type)
%PUBASE  Per-unit base quantities.
%
%   Usage:   b = puBase(Sbase, Vbase)          % single-phase (or per-phase) bases
%            b = puBase(S3, VLL, '3ph')        % 3-phase: S3 = total VA, VLL = line voltage
%   Inputs:  Sbase - base apparent power (VA)
%            Vbase - base voltage (V); for '3ph' this is the LINE voltage
%            type  - '1ph' (default) or '3ph'
%   Output:  struct b with S, V, I, Z, Y bases:
%              1ph: I = S/V,              Z = V^2/S
%              3ph: I = S3/(sqrt(3) VLL), Z = VLL^2/S3
%   Notes:   A per-unit value = actual / base.  Each transformer side has its own Vbase.
%   Slides:  L4 sl.81-82
%   Example: b = puBase(1000, 120); Zpu = (1.2 + 0.3j)/b.Z
%   See also: puChange
  if nargin < 3, type = '1ph'; end
  b.S = Sbase; b.V = Vbase;
  if strcmpi(type, '3ph')
    b.I = Sbase/(sqrt(3)*Vbase);
  else
    b.I = Sbase/Vbase;
  end
  b.Z = Vbase^2/Sbase;
  b.Y = 1/b.Z;
  if nargout == 0, pr(b, 'base'); end
end
