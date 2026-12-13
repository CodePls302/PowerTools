function varargout = sgPower(E, V, delta_deg, Xs, R)
%SGPOWER  Per-phase power delivered by a generator with |E| at load angle delta to a bus V.
%
%   Usage:   r = sgPower(E, V, delta_deg, Xs)          % R = 0 (classic power-angle equation)
%            r = sgPower(E, V, delta_deg, Xs, R)
%   Inputs:  E - |E| internal EMF magnitude   V - |V| bus voltage magnitude (taken at 0 deg)
%            delta_deg - load angle (deg, scalar or vector)   Xs - reactance   R - resistance (default 0)
%   Output:  struct r: P, Q (delivered to the bus, per phase), I (current phasor),
%            Pmax (R = 0: E V/Xs, reached at 90 deg)
%   Formula: R = 0:  P = (E V/Xs) sin(delta),  Q = (E V cos(delta) - V^2)/Xs
%            general: S = V conj((E e^{j delta} - V)/(R + jXs))
%   Notes:   Multiply by 3 for three-phase totals. Works with transient values (E', X'd) too.
%   Slides:  L7 sl.71-75, L11 sl.49-53
%   Example: r = sgPower(1.2, 1, 30, 0.5)          % P = 1.2 pu
%   See also: sgDelta, sgSolve, salientP, eac
  if nargin < 5, R = 0; end
  d = delta_deg*pi/180;
  r.I = (E*exp(1j*d) - V)/(R + 1j*Xs);
  S = V*conj(r.I);
  r.P = real(S); r.Q = imag(S);
  if R == 0, r.Pmax = E*V/Xs; else, Zm = abs(R + 1j*Xs); r.Pmax = V/Zm*(E - V*R/Zm); end
  if nargout, varargout{1} = r; else, pr(r, 'SGpower'); end
end
