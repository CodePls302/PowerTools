function varargout = noseCurve(M, Vs, pf, type, P)
%NOSECURVE  Load voltage vs load power through a line (P-V "nose" curve), fixed source voltage.
%
%   Usage:   r = noseCurve(M, Vs, pf, 'lag')            % P from 0 up to the maximum (nose)
%            r = noseCurve(M, Vs, pf, 'lag', Pvec)      % chosen load powers
%            noseCurve(...)                             % no output: plots both branches
%   Inputs:  M  - line ABCD (per phase)   Vs - |sending voltage| (per phase, held constant)
%            pf - load power factor   type - 'lag' or 'lead'   P - per-phase load powers
%   Output:  struct r: P, Vhigh (normal operating branch), Vlow (unstable branch),
%            Pnose (maximum deliverable power at this pf), Vnose (load voltage at the nose)
%   Formula: with VL at 0 deg and IL = P(1 -/+ j tan phi)/VL:
%            |A|^2 x^2 + (2 Re{A conj(c)} - Vs^2) x + |c|^2 = 0,  x = VL^2,  c = B P (1 -/+ j tan phi)
%   Slides:  L11 sl.10-17, 24-26, 28-32
%   Example: noseCurve(abcdLine(0,1e-6,11e-12,0,480e3,60), 1, 0.95, 'lag')   % pu-scaled line
%   See also: loadVoltage, lineReg
  s = 1; if strcmpi(type, 'lead'), s = -1; end
  A = M(1,1); B = M(1,2);
  t = tan(acos(pf));
  k = B*(1 - 1j*s*t);                       % c = k*P
  % nose: discriminant = 0  ->  (2 Re{A conj(k)} P - Vs^2)^2 = 4 |A|^2 |k|^2 P^2
  q2 = 4*real(A*conj(k))^2 - 4*abs(A)^2*abs(k)^2;
  q1 = -4*real(A*conj(k))*Vs^2;
  q0 = Vs^4;
  rt = roots([q2 q1 q0]);
  rt = rt(abs(imag(rt)) < 1e-9 & real(rt) > 0);
  r.Pnose = min(real(rt));
  if nargin < 5 || isempty(P), P = linspace(0, r.Pnose, 300); end
  r.P = P(:).';
  r.Vhigh = NaN(size(r.P)); r.Vlow = r.Vhigh;
  for n = 1:numel(r.P)
    c = k*r.P(n);
    x = roots([abs(A)^2, 2*real(A*conj(c)) - Vs^2, abs(c)^2]);
    x = x(abs(imag(x)) < 1e-6*max(1, abs(x)) & real(x) >= 0);
    if ~isempty(x)
      r.Vhigh(n) = sqrt(max(real(x))); r.Vlow(n) = sqrt(min(real(x)));
    end
  end
  c = k*r.Pnose; x = -(2*real(A*conj(c)) - Vs^2)/(2*abs(A)^2);
  r.Vnose = sqrt(x);
  if nargout
    varargout{1} = r;
  else
    plot(r.P, r.Vhigh, 'b', r.P, r.Vlow, 'b--', 'LineWidth', 1.8); grid on; hold on;
    xlabel('Load power P (per phase)'); ylabel('|V_L|');
    title(sprintf('Nose curve, pf %.2f %s: P_{max} = %.4g', pf, type, r.Pnose));
  end
end
