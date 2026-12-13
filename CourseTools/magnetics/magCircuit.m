function varargout = magCircuit(N, I, R, A)
%MAGCIRCUIT  Solve a single-loop magnetic circuit (Ohm's law for magnetics).
%
%   Usage:   r = magCircuit(N, I, Rlist)          % Rlist = reluctances in series (vector)
%            r = magCircuit(N, I, Rlist, Alist)   % also flux density in each segment
%   Inputs:  N - turns    I - current (A)   (use N = 1, I = total MMF for several windings)
%            R - vector of series reluctances (combine parallel paths first with par())
%            A - (optional) cross-section of each segment (m^2), same length as R
%   Output:  struct r: F = N*I (A-turns), Rtot, phi = F/Rtot (Wb), L = N^2/Rtot (H),
%            Fdrop = phi*R_k (MMF drop on each segment), B = phi/A_k (T) if A given
%   Slides:  L4 sl.16-18 (two windings: F = N1 I1 - N2 I2), sl.23-24, sl.31 (L = N^2/R)
%   Example: r = magCircuit(200, 1.5, [reluctance(0.4,1e-3,3000) reluctance(0.5e-3,1e-3)])
%   See also: reluctance, par
  r.F = N*I;
  r.Rtot = sum(R);
  r.phi = r.F/r.Rtot;
  r.L = N^2/r.Rtot;
  r.Fdrop = r.phi*R;
  if nargin >= 4, r.B = r.phi./A; end
  if nargout, varargout{1} = r; else, pr(r, 'mag'); end
end
