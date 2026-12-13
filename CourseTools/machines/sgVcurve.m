function varargout = sgVcurve(P, V, R, Xs, If, k)
%SGVCURVE  V-curve of a grid-connected generator: armature current vs field current at fixed P.
%
%   Usage:   r = sgVcurve(P, V, R, Xs, Ifvec, k)    % k = |E|/If = w LfM/sqrt(2)
%            r = sgVcurve(P, V, R, Xs, Evec)        % sweep |E| directly
%            sgVcurve(...)                          % no output: plots |I| vs If (or |E|)
%   Inputs:  P - per-phase power (held constant by the prime mover)   V - bus |V| (0 deg)
%            R, Xs - armature resistance and synchronous reactance
%            If - vector of field currents (or |E| values if k is omitted)
%   Output:  struct r: If, E, delta_deg, I (phasors), Imag, pf (+ lag / - lead sign on Q), Q,
%            IfMinCurrent (field current at unity pf = bottom of the V), Imin
%   Notes:   Points where P cannot be reached (E too small) are NaN.
%   Slides:  L7 sl.117-126
%   Example: sgVcurve(10e6, 25e3, 0.4, 15.08, linspace(20,120,300), 2*pi*60*1.4/sqrt(2))
%   See also: sgDelta, sgCapability, sgSolve
  if nargin < 6, k = 1; end
  r.If = If(:).';
  r.E = k*r.If;
  r.delta_deg = sgDelta(P, r.E, V, Xs, R);
  d = r.delta_deg*pi/180;
  r.I = (r.E.*exp(1j*d) - V)/(R + 1j*Xs);
  r.Imag = abs(r.I);
  S = V*conj(r.I);
  r.Q = imag(S);
  r.pf = cos(angle(r.I));
  [r.Imin, i] = min(r.Imag);
  r.IfMinCurrent = r.If(i);
  if nargout
    varargout{1} = r;
  else
    plot(r.If, r.Imag, 'LineWidth', 1.8); grid on; hold on;
    if k == 1, xlabel('|E| (V)'); else, xlabel('Field current I_f (A)'); end
    ylabel('|I_a| (A)'); title(sprintf('V-curve, P = %g per phase', P));
  end
end
