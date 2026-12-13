function varargout = xfmrSC(Vsc, Isc, Psc, f)
%XFMRSC  Short-circuit test -> series (winding + leakage) impedance.
%
%   Usage:   r = xfmrSC(Vsc, Isc, Psc, f)
%   Inputs:  Vsc - test voltage (V RMS)  Isc - test current (A RMS)  Psc - power (W)  f - Hz
%   Output:  struct r: Zeq (magnitude), Req = R1 + R2', Xeq, Leq = L1l + L2l', Zc (complex Req + jXeq)
%   Formula: Req = P/I^2,  |Zeq| = V/I,  Xeq = sqrt(|Zeq|^2 - Req^2)
%   Notes:   Referred to the side the test was done on (usually the HV side).
%   Slides:  L4 sl.58
%   Example: r = xfmrSC(21, 10, 200, 60)
%   See also: xfmrOC, xfmrSolve
  r.Zeq = Vsc/Isc;
  r.Req = Psc/Isc^2;
  r.Xeq = sqrt(r.Zeq^2 - r.Req^2);
  r.Leq = r.Xeq/(2*pi*f);
  r.Zc = r.Req + 1j*r.Xeq;
  if nargout, varargout{1} = r; else, pr(r, 'SC'); end
end
